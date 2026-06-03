import type { McpRequest } from "@yaakapp-internal/models";
import type { CSSProperties } from "react";

interface Props {
  activeRequest: McpRequest;
  style: CSSProperties;
}

export function McpRequestLayout({ activeRequest, style }: Props) {
  return <div>Hello, World!</div>;
}
