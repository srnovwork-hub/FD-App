-- ShiftOps initial Supabase schema baseline.
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE properties (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(200) NOT NULL,
  address TEXT,
  brand VARCHAR(100),
  total_rooms INTEGER DEFAULT 90,
  timezone VARCHAR(50) DEFAULT 'America/Toronto',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  property_id UUID REFERENCES properties(id),
  email VARCHAR(200) UNIQUE NOT NULL,
  full_name VARCHAR(200) NOT NULL,
  display_name VARCHAR(100),
  role VARCHAR(50) NOT NULL,
  preferred_shift VARCHAR(10),
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE rooms (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  property_id UUID REFERENCES properties(id),
  room_number VARCHAR(10) NOT NULL,
  room_type VARCHAR(100),
  room_code VARCHAR(20),
  floor INTEGER,
  is_accessible BOOLEAN DEFAULT FALSE,
  is_roll_in BOOLEAN DEFAULT FALSE,
  status VARCHAR(30) DEFAULT 'vacant',
  ooo_reason TEXT,
  ooo_start DATE,
  ooo_expected_end DATE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(property_id, room_number)
);

CREATE TABLE shifts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  property_id UUID NOT NULL REFERENCES properties(id),
  shift_type VARCHAR(10) NOT NULL CHECK (shift_type IN ('am', 'pm', 'na')),
  shift_date DATE NOT NULL,
  agent_id UUID NOT NULL REFERENCES users(id),
  start_time TIMESTAMPTZ,
  end_time TIMESTAMPTZ,
  pass_on_acknowledged BOOLEAN DEFAULT FALSE,
  pass_on_acknowledged_at TIMESTAMPTZ,
  checklist_completed BOOLEAN DEFAULT FALSE,
  checklist_completed_at TIMESTAMPTZ,
  stats_occupancy INTEGER CHECK (stats_occupancy IS NULL OR stats_occupancy BETWEEN 0 AND 90),
  stats_arrivals INTEGER,
  stats_pending_departures INTEGER,
  stats_departed INTEGER,
  stats_pickups VARCHAR(50) DEFAULT '00 ( , )',
  coffee_hot_water_time TIME,
  pass_on_submitted BOOLEAN DEFAULT FALSE,
  pass_on_submitted_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE pass_on_notes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  property_id UUID NOT NULL REFERENCES properties(id),
  shift_id UUID NOT NULL REFERENCES shifts(id),
  author_id UUID NOT NULL REFERENCES users(id),
  section VARCHAR(50) NOT NULL,
  room_number VARCHAR(10),
  guest_last_name VARCHAR(100),
  guest_first_name VARCHAR(100),
  note_text TEXT NOT NULL,
  priority VARCHAR(20) DEFAULT 'low',
  status VARCHAR(30) DEFAULT 'open',
  follow_up_target VARCHAR(50),
  is_pinned BOOLEAN DEFAULT FALSE,
  is_carried_forward BOOLEAN DEFAULT FALSE,
  carried_from_note_id UUID REFERENCES pass_on_notes(id),
  carry_forward_count INTEGER DEFAULT 0,
  resolved_by UUID REFERENCES users(id),
  resolved_at TIMESTAMPTZ,
  resolution_note TEXT,
  is_deleted BOOLEAN DEFAULT FALSE,
  deleted_by UUID REFERENCES users(id),
  deleted_at TIMESTAMPTZ,
  original_text TEXT,
  embedding vector(1536),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE pass_on_threads (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  note_id UUID NOT NULL REFERENCES pass_on_notes(id),
  author_id UUID NOT NULL REFERENCES users(id),
  reply_text TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  is_deleted BOOLEAN DEFAULT FALSE
);

CREATE TABLE pass_on_attachments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  note_id UUID REFERENCES pass_on_notes(id),
  thread_id UUID REFERENCES pass_on_threads(id),
  uploader_id UUID NOT NULL REFERENCES users(id),
  file_type VARCHAR(20),
  file_url TEXT NOT NULL,
  thumbnail_url TEXT,
  file_size_bytes INTEGER,
  duration_seconds INTEGER,
  transcription TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  CHECK (note_id IS NOT NULL OR thread_id IS NOT NULL)
);

CREATE TABLE pass_on_acknowledgements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  shift_id UUID NOT NULL REFERENCES shifts(id),
  user_id UUID NOT NULL REFERENCES users(id),
  acknowledged_at TIMESTAMPTZ DEFAULT NOW(),
  device_info TEXT,
  UNIQUE(shift_id, user_id)
);

CREATE TABLE read_receipts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  note_id UUID NOT NULL REFERENCES pass_on_notes(id),
  user_id UUID NOT NULL REFERENCES users(id),
  read_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(note_id, user_id)
);

CREATE TABLE escalations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  note_id UUID NOT NULL REFERENCES pass_on_notes(id),
  triggered_by UUID REFERENCES users(id),
  trigger_reason VARCHAR(100),
  status VARCHAR(30) DEFAULT 'pending',
  acknowledged_by UUID REFERENCES users(id),
  acknowledged_at TIMESTAMPTZ,
  resolved_by UUID REFERENCES users(id),
  resolved_at TIMESTAMPTZ,
  resolution_note TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE dnr_guests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  property_id UUID REFERENCES properties(id),
  list_type VARCHAR(20) DEFAULT 'blacklist',
  first_name VARCHAR(100),
  last_name VARCHAR(100) NOT NULL,
  date_added DATE,
  address TEXT,
  city VARCHAR(100),
  phone VARCHAR(30),
  reason TEXT NOT NULL,
  added_by UUID REFERENCES users(id),
  is_active BOOLEAN DEFAULT TRUE,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE checklist_templates (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  property_id UUID REFERENCES properties(id),
  shift_type VARCHAR(10) NOT NULL CHECK (shift_type IN ('am', 'pm', 'na')),
  version INTEGER DEFAULT 1,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE checklist_template_items (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  template_id UUID REFERENCES checklist_templates(id),
  task_name VARCHAR(200) NOT NULL,
  category VARCHAR(100),
  description TEXT,
  frequency VARCHAR(50) DEFAULT 'daily',
  priority VARCHAR(20) DEFAULT 'medium',
  estimated_minutes INTEGER,
  requires_photo BOOLEAN DEFAULT FALSE,
  requires_note BOOLEAN DEFAULT FALSE,
  requires_manager_approval BOOLEAN DEFAULT FALSE,
  can_skip BOOLEAN DEFAULT TRUE,
  is_mandatory BOOLEAN DEFAULT FALSE,
  sort_order INTEGER,
  depends_on_item_id UUID REFERENCES checklist_template_items(id),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE shift_checklists (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  shift_id UUID REFERENCES shifts(id),
  template_id UUID REFERENCES checklist_templates(id),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE checklist_item_completions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  shift_checklist_id UUID REFERENCES shift_checklists(id),
  template_item_id UUID REFERENCES checklist_template_items(id),
  completed_by UUID REFERENCES users(id),
  status VARCHAR(30) DEFAULT 'not_started',
  completed_at TIMESTAMPTZ,
  note TEXT,
  skip_reason TEXT,
  manager_approved_by UUID REFERENCES users(id),
  manager_approved_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE cooktop_tracker (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  property_id UUID REFERENCES properties(id),
  room_id UUID REFERENCES rooms(id),
  room_number VARCHAR(10),
  guest_last_name VARCHAR(100),
  issued_by UUID REFERENCES users(id),
  issued_at TIMESTAMPTZ DEFAULT NOW(),
  returned_at TIMESTAMPTZ,
  returned_by UUID REFERENCES users(id),
  notes TEXT
);

CREATE TABLE extended_stay_tracker (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  property_id UUID REFERENCES properties(id),
  room_id UUID REFERENCES rooms(id),
  room_number VARCHAR(10),
  guest_last_name VARCHAR(100),
  guest_first_name VARCHAR(100),
  check_in_date DATE,
  projected_checkout DATE,
  nights_in INTEGER,
  notes TEXT,
  flagged_by UUID REFERENCES users(id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE late_checkout_tracker (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  property_id UUID REFERENCES properties(id),
  checkout_date DATE NOT NULL,
  time_slot VARCHAR(20) NOT NULL,
  room_number VARCHAR(10),
  guest_last_name VARCHAR(100),
  approved_by UUID REFERENCES users(id),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE audit_log (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  action VARCHAR(100) NOT NULL,
  table_name VARCHAR(100),
  record_id UUID,
  old_value JSONB,
  new_value JSONB,
  ip_address INET,
  device_info TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_shifts_property_date ON shifts(property_id, shift_date);
CREATE INDEX idx_shifts_agent ON shifts(agent_id);
CREATE INDEX idx_notes_shift ON pass_on_notes(shift_id);
CREATE INDEX idx_notes_status ON pass_on_notes(status);
CREATE INDEX idx_notes_section ON pass_on_notes(section);
CREATE INDEX idx_notes_room ON pass_on_notes(room_number);
CREATE INDEX idx_notes_guest ON pass_on_notes(guest_last_name);
CREATE INDEX idx_notes_priority ON pass_on_notes(priority);
CREATE INDEX idx_notes_created ON pass_on_notes(created_at);
CREATE INDEX idx_notes_fts ON pass_on_notes USING GIN (to_tsvector('english', note_text));
CREATE INDEX idx_dnr_last_name ON dnr_guests(last_name);
CREATE INDEX idx_dnr_first_name ON dnr_guests(first_name);
CREATE INDEX idx_notes_embedding ON pass_on_notes USING ivfflat (embedding vector_cosine_ops);
