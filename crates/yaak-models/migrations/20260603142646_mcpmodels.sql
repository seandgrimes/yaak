CREATE TABLE mcp_requests
(
    id                  TEXT                                 NOT NULL
        PRIMARY KEY,
    model               TEXT     DEFAULT 'mcp_request'       NOT NULL,
    workspace_id        TEXT                                 NOT NULL
        REFERENCES workspaces
            ON DELETE CASCADE,
    folder_id           TEXT
        REFERENCES folders
            ON DELETE CASCADE,
    created_at          DATETIME DEFAULT CURRENT_TIMESTAMP   NOT NULL,
    updated_at          DATETIME DEFAULT CURRENT_TIMESTAMP   NOT NULL,
    deleted_at          DATETIME,
    authentication      TEXT     DEFAULT '{}'                NOT NULL,
    authentication_type TEXT,
    description         TEXT                                 NOT NULL,
    name                TEXT                                 NOT NULL,
    url                 TEXT                                 NOT NULL,
    headers             TEXT                                 NOT NULL,
    body                TEXT                                 NOT NULL,
    body_type           TEXT,
    method              TEXT,
    selected_tool       TEXT,
    sort_priority       REAL                                 NOT NULL,
    url_parameters      TEXT     DEFAULT '[]'                NOT NULL,
    setting_send_cookies TEXT TEXT DEFAULT '{"enabled":false,"value":true}' NOT NULL,
    setting_store_cookies TEXT DEFAULT '{"enabled":false,"value":true}' NOT NULL,
    setting_validate_certificates TEXT DEFAULT '{"enabled":false,"value":true}' NOT NULL,
    setting_follow_redirects TEXT DEFAULT '{"enabled":false,"value":true}' NOT NULL,
    setting_request_timeout TEXT DEFAULT '{"enabled":false,"value":0}' NOT NULL
);

CREATE TABLE mcp_connections
(
    id           TEXT                                    NOT NULL
        PRIMARY KEY,
    model        TEXT     DEFAULT 'mcp_connection'       NOT NULL,
    workspace_id TEXT                                    NOT NULL
        REFERENCES workspaces
            ON DELETE CASCADE,
    request_id   TEXT                                    NOT NULL
        REFERENCES mcp_requests
            ON DELETE CASCADE,
    created_at   DATETIME DEFAULT CURRENT_TIMESTAMP      NOT NULL,
    updated_at   DATETIME DEFAULT CURRENT_TIMESTAMP      NOT NULL,
    url          TEXT                                    NOT NULL,
    state        TEXT                                    NOT NULL,
    status       INTEGER  DEFAULT -1                     NOT NULL,
    error        TEXT                                    NULL,
    elapsed      INTEGER  DEFAULT 0                      NOT NULL,
    headers      TEXT     DEFAULT '{}'                   NOT NULL
);