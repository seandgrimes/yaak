use crate::client_db::ClientDb;
use crate::error::Result;
use crate::models::{McpConnection, McpConnectionIden, McpConnectionState, WebsocketConnection, WebsocketConnectionIden};
use crate::queries::MAX_HISTORY_ITEMS;
use crate::util::UpdateSource;
use log::debug;
use sea_query::{Expr, Query, SqliteQueryBuilder};
use sea_query_rusqlite::RusqliteBinder;

impl<'a> ClientDb<'a> {
    pub fn delete_all_mcp_connections_for_request(
        &self,
        request_id: &str,
        source: &UpdateSource,
    ) -> Result<()> {
        let responses = self.list_mcp_connections_for_request(request_id)?;
        for m in responses {
            self.delete(&m, source)?;
        }
        Ok(())
    }

    pub fn list_mcp_connections_for_request(
        &self,
        request_id: &str,
    ) -> Result<Vec<McpConnection>> {
        self.find_many(McpConnectionIden::RequestId, request_id, None)
    }
}