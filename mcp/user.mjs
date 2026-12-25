// MCP server for everyone who uses this project: it only reads. See mcp/README.md.
import { serve } from "./kit.mjs";
import * as config from "./modules.mjs";

serve(config, "user");
