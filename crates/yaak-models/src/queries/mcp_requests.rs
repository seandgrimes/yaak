use crate::client_db::ClientDb;
use crate::error::Result;
use crate::models::McpRequest;
use crate::util::UpdateSource;

impl<'a> ClientDb<'a> {
    pub fn delete_mcp_request(
        &self,
        mcp_request: &McpRequest,
        source: &UpdateSource,
    ) -> Result<McpRequest> {
        self.delete_all_mcp_connections_for_request(mcp_request.id.as_str(), source)?;
        self.delete(mcp_request, source)
    }
}