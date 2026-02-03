#!/usr/bin/env node

import module from "node:module";

// https://nodejs.org/api/module.html#module-compile-cache
if (module.enableCompileCache && !process.env.NODE_DISABLE_COMPILE_CACHE) {
  try {
    module.enableCompileCache();
  } catch {
    // Ignore errors
  }
}

<<<<<<< HEAD
await import("./dist/entry.mjs");
=======
await import("./dist/entry.js");
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
