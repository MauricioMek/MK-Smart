-- agent_action_requests_queue
CREATE INDEX agent_action_requests_queue ON agent_action_requests(tenant_id, status, created_at DESC);

-- agent_conversations_tenant_actor
CREATE INDEX agent_conversations_tenant_actor ON agent_conversations(tenant_id, actor_user_id, updated_at DESC);

-- agent_conversations_tenant_status
CREATE INDEX agent_conversations_tenant_status ON agent_conversations(tenant_id, status, updated_at DESC);

-- agent_knowledge_tenant_status
CREATE INDEX agent_knowledge_tenant_status ON agent_knowledge(tenant_id, status, updated_at DESC);

-- agent_messages_conversation_time
CREATE INDEX agent_messages_conversation_time ON agent_messages(tenant_id, conversation_id, created_at);

-- appointments_professional_starts
CREATE INDEX appointments_professional_starts ON appointments(tenant_id, professional_user_id, starts_at);

-- appointments_tenant_starts
CREATE INDEX appointments_tenant_starts ON appointments(tenant_id, starts_at, status);

-- audit_events_actor_time
CREATE INDEX audit_events_actor_time ON audit_events(actor_user_id, created_at DESC);

-- audit_events_tenant_time
CREATE INDEX audit_events_tenant_time ON audit_events(tenant_id, created_at DESC);

-- clinical_records_patient_portal
CREATE INDEX clinical_records_patient_portal ON clinical_records(tenant_id, patient_id, patient_visible, status, created_at DESC);

-- clinical_records_patient_time
CREATE INDEX clinical_records_patient_time ON clinical_records(tenant_id, patient_id, created_at DESC);

-- crm_leads_tenant_owner
CREATE INDEX crm_leads_tenant_owner ON crm_leads(tenant_id, owner_user_id, updated_at DESC);

-- crm_leads_tenant_status_followup
CREATE INDEX crm_leads_tenant_status_followup ON crm_leads(tenant_id, status, next_follow_up_at);

-- financial_entries_tenant_status_due
CREATE INDEX financial_entries_tenant_status_due ON financial_entries(tenant_id, status, due_date);

-- imported_payments_import
CREATE INDEX imported_payments_import ON imported_payments(tenant_id, import_id, reconciliation_status);

-- invitations_tenant_email
CREATE INDEX invitations_tenant_email ON invitations(tenant_id, email, created_at DESC);

-- memberships_tenant_role_status
CREATE INDEX memberships_tenant_role_status ON memberships(tenant_id, role_id, status);

-- memberships_user_status
CREATE INDEX memberships_user_status ON memberships(user_id, status, tenant_id);

-- patient_documents_patient_created
CREATE INDEX patient_documents_patient_created ON patient_documents(tenant_id, patient_id, created_at DESC);

-- patients_tenant_status_created
CREATE INDEX patients_tenant_status_created ON patients(tenant_id, status, created_at DESC);

-- public_demo_requests_expiry
CREATE INDEX public_demo_requests_expiry ON public_demo_requests(expires_at);

-- public_demo_requests_status_created
CREATE INDEX public_demo_requests_status_created ON public_demo_requests(status, created_at DESC);

-- public_request_limits_updated
CREATE INDEX public_request_limits_updated ON public_request_limits(updated_at);

-- sessions_user_active
CREATE INDEX sessions_user_active ON sessions(user_id, revoked_at, expires_at);

-- users_email_lower_unique
CREATE UNIQUE INDEX users_email_lower_unique ON users(lower(email));

-- users_single_platform_owner
CREATE UNIQUE INDEX users_single_platform_owner ON users(global_role) WHERE global_role = 'platform_owner';

-- agent_action_requests
CREATE TABLE agent_action_requests (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL,
  conversation_id TEXT NOT NULL,
  requester_user_id TEXT NOT NULL REFERENCES users(id),
  action_type TEXT NOT NULL CHECK (action_type IN ('appointment','finance','clinical','contact','urgent','other')),
  details_encrypted TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','in_progress','resolved','dismissed')),
  resolution_encrypted TEXT,
  handled_by TEXT REFERENCES users(id),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id, conversation_id) REFERENCES agent_conversations(tenant_id, id) ON DELETE CASCADE,
  UNIQUE (tenant_id, id)
);

-- agent_configs
CREATE TABLE agent_configs (
  tenant_id TEXT PRIMARY KEY REFERENCES tenants(id) ON DELETE CASCADE,
  enabled INTEGER NOT NULL DEFAULT 1 CHECK (enabled IN (0, 1)),
  ai_enabled INTEGER NOT NULL DEFAULT 0 CHECK (ai_enabled IN (0, 1)),
  daily_request_limit INTEGER NOT NULL DEFAULT 100 CHECK (daily_request_limit BETWEEN 1 AND 200),
  daily_neuron_limit INTEGER NOT NULL DEFAULT 5000 CHECK (daily_neuron_limit BETWEEN 100 AND 8000),
  retention_days INTEGER NOT NULL DEFAULT 30 CHECK (retention_days BETWEEN 7 AND 365),
  handoff_message TEXT NOT NULL DEFAULT 'Vou encaminhar sua solicitação para a equipe da clínica.',
  updated_by TEXT REFERENCES users(id),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- agent_conversations
CREATE TABLE agent_conversations (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  actor_user_id TEXT NOT NULL REFERENCES users(id),
  channel TEXT NOT NULL DEFAULT 'web' CHECK (channel IN ('web','whatsapp')),
  status TEXT NOT NULL DEFAULT 'open' CHECK (status IN ('open','handoff','closed')),
  handoff_reason TEXT,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  UNIQUE (tenant_id, id)
);

-- agent_knowledge
CREATE TABLE agent_knowledge (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  category TEXT NOT NULL CHECK (category IN ('services','hours','location','booking','administrative','approved_guidance','other')),
  audience TEXT NOT NULL DEFAULT 'patient' CHECK (audience IN ('patient','staff','management','professional','reception','finance','commercial')),
  content_encrypted TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','published','archived')),
  version INTEGER NOT NULL DEFAULT 1 CHECK (version >= 1),
  created_by TEXT NOT NULL REFERENCES users(id),
  approved_by TEXT REFERENCES users(id),
  approved_at INTEGER,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  UNIQUE (tenant_id, id),
  CHECK ((status = 'published' AND approved_by IS NOT NULL AND approved_at IS NOT NULL) OR status != 'published')
);

-- agent_messages
CREATE TABLE agent_messages (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL,
  conversation_id TEXT NOT NULL,
  sender TEXT NOT NULL CHECK (sender IN ('user','assistant','system')),
  content_encrypted TEXT NOT NULL,
  source_ids_json TEXT NOT NULL DEFAULT '[]',
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id, conversation_id) REFERENCES agent_conversations(tenant_id, id) ON DELETE CASCADE,
  UNIQUE (tenant_id, id)
);

-- agent_usage_daily
CREATE TABLE agent_usage_daily (
  tenant_id TEXT NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  day_key TEXT NOT NULL,
  request_count INTEGER NOT NULL DEFAULT 0 CHECK (request_count >= 0),
  estimated_neurons INTEGER NOT NULL DEFAULT 0 CHECK (estimated_neurons >= 0),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  PRIMARY KEY (tenant_id, day_key)
);

-- appointments
CREATE TABLE appointments (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  unit_id TEXT NOT NULL,
  patient_id TEXT NOT NULL,
  professional_user_id TEXT NOT NULL,
  starts_at INTEGER NOT NULL,
  ends_at INTEGER NOT NULL,
  status TEXT NOT NULL DEFAULT 'scheduled' CHECK (status IN ('scheduled','confirmed','checked_in','in_progress','completed','cancelled','no_show')),
  reason_encrypted TEXT,
  internal_notes_encrypted TEXT,
  created_by TEXT NOT NULL REFERENCES users(id),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id, unit_id) REFERENCES units(tenant_id, id),
  FOREIGN KEY (tenant_id, patient_id) REFERENCES patients(tenant_id, id),
  FOREIGN KEY (tenant_id, professional_user_id) REFERENCES memberships(tenant_id, user_id),
  CHECK (ends_at > starts_at),
  UNIQUE (tenant_id, id)
);

-- audit_events
CREATE TABLE audit_events (
  id TEXT PRIMARY KEY,
  tenant_id TEXT,
  actor_user_id TEXT,
  request_id TEXT NOT NULL,
  action TEXT NOT NULL,
  resource_type TEXT NOT NULL,
  resource_id TEXT,
  outcome TEXT NOT NULL CHECK (outcome IN ('success','denied','failure')),
  metadata_json TEXT NOT NULL DEFAULT '{}',
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- auth_rate_limits
CREATE TABLE auth_rate_limits (
  bucket_hash TEXT PRIMARY KEY,
  window_started_at INTEGER NOT NULL,
  attempt_count INTEGER NOT NULL DEFAULT 0,
  blocked_until INTEGER NOT NULL DEFAULT 0
);

-- clinical_records
CREATE TABLE clinical_records (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  patient_id TEXT NOT NULL,
  appointment_id TEXT,
  author_user_id TEXT NOT NULL,
  record_type TEXT NOT NULL,
  content_encrypted TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','signed','amended','void')),
  version INTEGER NOT NULL DEFAULT 1,
  signed_at INTEGER,
  signed_by TEXT,
  signature_hash TEXT,
  replaces_record_id TEXT,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()), patient_visible INTEGER NOT NULL DEFAULT 0 CHECK (patient_visible IN (0,1)),
  FOREIGN KEY (tenant_id, patient_id) REFERENCES patients(tenant_id, id),
  FOREIGN KEY (tenant_id, appointment_id) REFERENCES appointments(tenant_id, id),
  FOREIGN KEY (tenant_id, author_user_id) REFERENCES memberships(tenant_id, user_id),
  FOREIGN KEY (tenant_id, signed_by) REFERENCES memberships(tenant_id, user_id),
  FOREIGN KEY (tenant_id, replaces_record_id) REFERENCES clinical_records(tenant_id, id),
  UNIQUE (tenant_id, id)
);

-- crm_leads
CREATE TABLE crm_leads (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  patient_id TEXT,
  full_name_encrypted TEXT NOT NULL,
  phone_encrypted TEXT,
  email_encrypted TEXT,
  source TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'new' CHECK (status IN ('new','contacted','qualified','scheduled','converted','lost')),
  owner_user_id TEXT,
  notes_encrypted TEXT,
  next_follow_up_at INTEGER,
  created_by TEXT NOT NULL REFERENCES users(id),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id, patient_id) REFERENCES patients(tenant_id, id),
  FOREIGN KEY (tenant_id, owner_user_id) REFERENCES memberships(tenant_id, user_id),
  UNIQUE (tenant_id, id)
);

-- d1_migrations
CREATE TABLE d1_migrations (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT UNIQUE, applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL);

-- financial_entries
CREATE TABLE financial_entries (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  patient_id TEXT,
  entry_type TEXT NOT NULL CHECK (entry_type IN ('receivable','payable','direct_billing','fiber_billing')),
  description_encrypted TEXT NOT NULL,
  amount_cents INTEGER NOT NULL CHECK (amount_cents >= 0),
  currency TEXT NOT NULL DEFAULT 'BRL',
  due_date TEXT,
  paid_at INTEGER,
  status TEXT NOT NULL DEFAULT 'open' CHECK (status IN ('draft','open','paid','overdue','cancelled','reconciled')),
  reconciled_payment_id TEXT,
  external_reference TEXT,
  created_by TEXT NOT NULL REFERENCES users(id),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id, patient_id) REFERENCES patients(tenant_id, id),
  UNIQUE (tenant_id, id)
);

-- idempotency_keys
CREATE TABLE idempotency_keys (
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  idempotency_key TEXT NOT NULL,
  request_hash TEXT NOT NULL,
  response_json TEXT,
  expires_at INTEGER NOT NULL,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  PRIMARY KEY (tenant_id, idempotency_key)
);

-- imported_payments
CREATE TABLE imported_payments (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  import_id TEXT NOT NULL,
  external_reference TEXT NOT NULL,
  paid_at INTEGER,
  amount_cents INTEGER NOT NULL CHECK (amount_cents >= 0),
  payer_reference_encrypted TEXT,
  reconciliation_status TEXT NOT NULL DEFAULT 'unmatched' CHECK (reconciliation_status IN ('unmatched','matched','ignored')),
  financial_entry_id TEXT,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id, import_id) REFERENCES payment_imports(tenant_id, id),
  FOREIGN KEY (tenant_id, financial_entry_id) REFERENCES financial_entries(tenant_id, id),
  UNIQUE (tenant_id, external_reference)
);

-- invitations
CREATE TABLE invitations (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  email TEXT NOT NULL,
  full_name_encrypted TEXT NOT NULL,
  role_id TEXT NOT NULL,
  unit_id TEXT,
  patient_id TEXT,
  token_hash TEXT NOT NULL UNIQUE,
  created_by TEXT NOT NULL REFERENCES users(id),
  expires_at INTEGER NOT NULL,
  accepted_at INTEGER,
  revoked_at INTEGER,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id, role_id) REFERENCES roles(tenant_id, id),
  FOREIGN KEY (tenant_id, unit_id) REFERENCES units(tenant_id, id)
);

-- memberships
CREATE TABLE memberships (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  user_id TEXT NOT NULL REFERENCES users(id),
  role_id TEXT NOT NULL,
  unit_id TEXT,
  patient_id TEXT,
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active','pending','disabled')),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  UNIQUE (tenant_id, user_id),
  UNIQUE (tenant_id, id),
  FOREIGN KEY (tenant_id, role_id) REFERENCES roles(tenant_id, id),
  FOREIGN KEY (tenant_id, unit_id) REFERENCES units(tenant_id, id)
);

-- password_reset_tokens
CREATE TABLE password_reset_tokens (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id),
  token_hash TEXT NOT NULL UNIQUE,
  expires_at INTEGER NOT NULL,
  used_at INTEGER,
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- patient_documents
CREATE TABLE patient_documents (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  patient_id TEXT NOT NULL,
  uploaded_by TEXT NOT NULL,
  object_key TEXT NOT NULL UNIQUE,
  original_name TEXT NOT NULL,
  content_type TEXT NOT NULL,
  byte_size INTEGER NOT NULL CHECK (byte_size >= 0),
  sha256 TEXT NOT NULL,
  category TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','available','quarantined','deleted')),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id, patient_id) REFERENCES patients(tenant_id, id),
  FOREIGN KEY (tenant_id, uploaded_by) REFERENCES memberships(tenant_id, user_id),
  UNIQUE (tenant_id, id)
);

-- patients
CREATE TABLE patients (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  user_id TEXT,
  full_name_encrypted TEXT NOT NULL,
  email_encrypted TEXT,
  phone_encrypted TEXT,
  birth_date_encrypted TEXT,
  document_encrypted TEXT,
  contact_preferences_json TEXT NOT NULL DEFAULT '{}',
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active','archived','restricted')),
  created_by TEXT NOT NULL,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  UNIQUE (tenant_id, id),
  FOREIGN KEY (tenant_id, user_id) REFERENCES memberships(tenant_id, user_id)
);

-- payment_imports
CREATE TABLE payment_imports (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  source_name TEXT NOT NULL,
  file_sha256 TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'uploaded' CHECK (status IN ('uploaded','review','reconciled','rejected')),
  imported_by TEXT NOT NULL REFERENCES users(id),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  UNIQUE (tenant_id, file_sha256)
);

-- plans
CREATE TABLE plans (
  id TEXT PRIMARY KEY,
  code TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active','retired')),
  limits_json TEXT NOT NULL DEFAULT '{}',
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- platform_usage_counters
CREATE TABLE platform_usage_counters (meter TEXT NOT NULL, period_key TEXT NOT NULL, quantity INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0), updated_at INTEGER NOT NULL DEFAULT (unixepoch()), PRIMARY KEY (meter, period_key));

-- provider_connections
CREATE TABLE provider_connections (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  provider TEXT NOT NULL CHECK (provider IN ('meta_whatsapp','meta_instagram','email','cloudflare_ai')),
  status TEXT NOT NULL DEFAULT 'not_configured' CHECK (status IN ('not_configured','pending','connected','error','disabled')),
  external_account_id TEXT,
  secret_reference TEXT,
  metadata_json TEXT NOT NULL DEFAULT '{}',
  last_checked_at INTEGER,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  UNIQUE (tenant_id, provider),
  UNIQUE (tenant_id, id)
);

-- public_demo_requests
CREATE TABLE public_demo_requests (
  id TEXT PRIMARY KEY,
  clinic_name_encrypted TEXT NOT NULL,
  contact_name_encrypted TEXT NOT NULL,
  email_encrypted TEXT NOT NULL,
  phone_encrypted TEXT,
  team_size TEXT,
  interest TEXT NOT NULL,
  message_encrypted TEXT,
  consent_at INTEGER NOT NULL,
  status TEXT NOT NULL DEFAULT 'new' CHECK (status IN ('new','contacted','qualified','converted','closed')),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  expires_at INTEGER NOT NULL
);

-- public_request_limits
CREATE TABLE public_request_limits (
  bucket_hash TEXT PRIMARY KEY,
  window_started_at INTEGER NOT NULL,
  request_count INTEGER NOT NULL DEFAULT 0,
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- role_permissions
CREATE TABLE role_permissions (
  role_id TEXT NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
  permission_code TEXT NOT NULL,
  PRIMARY KEY (role_id, permission_code)
);

-- roles
CREATE TABLE roles (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  slug TEXT NOT NULL,
  name TEXT NOT NULL,
  description TEXT,
  is_system INTEGER NOT NULL DEFAULT 0 CHECK (is_system IN (0,1)),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  UNIQUE (tenant_id, id),
  UNIQUE (tenant_id, slug)
);

-- sessions
CREATE TABLE sessions (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id),
  token_hash TEXT NOT NULL UNIQUE,
  active_tenant_id TEXT REFERENCES tenants(id),
  csrf_hash TEXT NOT NULL,
  expires_at INTEGER NOT NULL,
  revoked_at INTEGER,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  last_seen_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- tenant_subscriptions
CREATE TABLE tenant_subscriptions (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL UNIQUE REFERENCES tenants(id),
  plan_id TEXT NOT NULL REFERENCES plans(id),
  status TEXT NOT NULL DEFAULT 'pilot' CHECK (status IN ('pilot','active','past_due','cancelled')),
  started_at INTEGER NOT NULL DEFAULT (unixepoch()),
  current_period_end INTEGER,
  provider TEXT,
  provider_subscription_ref TEXT,
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- tenants
CREATE TABLE tenants (
  id TEXT PRIMARY KEY,
  display_name TEXT NOT NULL,
  legal_name TEXT,
  tax_id_encrypted TEXT,
  status TEXT NOT NULL DEFAULT 'trial' CHECK (status IN ('trial','active','suspended','closed')),
  timezone TEXT NOT NULL DEFAULT 'America/Sao_Paulo',
  locale TEXT NOT NULL DEFAULT 'pt-BR',
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  closed_at INTEGER
);

-- units
CREATE TABLE units (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  name TEXT NOT NULL,
  timezone TEXT NOT NULL DEFAULT 'America/Sao_Paulo',
  address_json TEXT NOT NULL DEFAULT '{}',
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  UNIQUE (tenant_id, id),
  UNIQUE (tenant_id, name)
);

-- usage_counters
CREATE TABLE usage_counters (
  tenant_id TEXT NOT NULL REFERENCES tenants(id),
  meter TEXT NOT NULL,
  period_key TEXT NOT NULL,
  quantity INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  PRIMARY KEY (tenant_id, meter, period_key)
);

-- users
CREATE TABLE users (
  id TEXT PRIMARY KEY,
  email TEXT NOT NULL,
  full_name_encrypted TEXT NOT NULL,
  password_hash TEXT NOT NULL,
  global_role TEXT CHECK (global_role IN ('platform_owner') OR global_role IS NULL),
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active','invited','disabled','deleted')),
  password_changed_at INTEGER,
  last_login_at INTEGER,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- webhook_events
CREATE TABLE webhook_events (
  id TEXT PRIMARY KEY,
  provider TEXT NOT NULL,
  external_event_id TEXT NOT NULL,
  event_type TEXT NOT NULL,
  payload_hash TEXT NOT NULL,
  payload_encrypted TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'received' CHECK (status IN ('received','processing','processed','failed','ignored')),
  received_at INTEGER NOT NULL DEFAULT (unixepoch()),
  processed_at INTEGER,
  error_code TEXT,
  UNIQUE (provider, external_event_id)
);

-- appointments_no_overlapping_booking
CREATE TRIGGER appointments_no_overlapping_booking BEFORE INSERT ON appointments
WHEN NEW.status NOT IN ('cancelled','no_show') AND EXISTS (
  SELECT 1 FROM appointments a WHERE a.tenant_id = NEW.tenant_id AND a.status NOT IN ('cancelled','no_show')
  AND a.starts_at < NEW.ends_at AND a.ends_at > NEW.starts_at
  AND (a.professional_user_id = NEW.professional_user_id OR a.patient_id = NEW.patient_id)
)
BEGIN SELECT RAISE(ABORT, 'appointment overlap'); END;

-- audit_events_immutable_delete
CREATE TRIGGER audit_events_immutable_delete BEFORE DELETE ON audit_events BEGIN SELECT RAISE(ABORT, 'audit_events are append-only'); END;

-- audit_events_immutable_update
CREATE TRIGGER audit_events_immutable_update BEFORE UPDATE ON audit_events BEGIN SELECT RAISE(ABORT, 'audit_events are append-only'); END;
