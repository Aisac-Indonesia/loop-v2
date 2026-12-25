// MCP server for the people who maintain this project. See mcp/README.md.
import { serve } from "./kit.mjs";
import * as config from "./modules.mjs";

serve(config, "admin");
