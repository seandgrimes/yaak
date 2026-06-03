import {
  grpcRequestsAtom,
  httpRequestsAtom,
  mcpRequestsAtom,
  websocketRequestsAtom,
} from "@yaakapp-internal/models";
import { atom, useAtomValue } from "jotai";

export const allRequestsAtom = atom((get) => [
  ...get(httpRequestsAtom),
  ...get(grpcRequestsAtom),
  ...get(websocketRequestsAtom),
  ...get(mcpRequestsAtom),
]);

export function useAllRequests() {
  return useAtomValue(allRequestsAtom);
}
