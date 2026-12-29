return {
  -- ==========================================
  -- Basic Motions
  -- ==========================================
  {
    title = 'First Non-Blank',
    instruction = 'Move to the first non-blank character using ^',
    lines = { '    hello world' },
    start = { 1, 0 },
    expect = { cursor = { 1, 4 } },
  },
  {
    title = 'Beginning of Line',
    instruction = 'Move to the beginning of the line using 0',
    lines = { 'hello world' },
    start = { 1, 6 },
    expect = { cursor = { 1, 0 } },
  },
  {
    title = 'Character Search',
    instruction = 'Find the character x using fx',
    lines = { 'find the x here' },
    start = { 1, 0 },
    expect = { cursor = { 1, 9 } },
  },
  {
    title = 'Next Line',
    instruction = 'Move down one line using j',
    lines = {
      'first line',
      'second line',
      'third line',
    },
    start = { 1, 0 },
    expect = { cursor = { 2, 0 } },
  },
  {
    title = 'Last Line',
    instruction = 'Jump to the last line using G',
    lines = {
      'first line',
      'second line',
      'third line',
    },
    start = { 1, 0 },
    expect = { cursor = { 3, 0 } },
  },
  {
    title = 'Matching Bracket',
    instruction = 'Jump to the matching bracket using %',
    lines = { 'call(foo)' },
    start = { 1, 4 },
    expect = { cursor = { 1, 8 } },
  },

  -- ==========================================
  -- Editing
  -- ==========================================
  {
    title = 'Delete Character',
    instruction = 'Delete the first character using x',
    lines = { 'cat' },
    start = { 1, 0 },
    expect = { lines = { 'at' } },
  },
  {
    title = 'Delete to End',
    instruction = 'Delete from the cursor to the end of line using D',
    lines = { 'hello world' },
    start = { 1, 5 },
    expect = { lines = { 'hello' } },
  },
  {
    title = 'Delete Line',
    instruction = 'Delete the current line using dd',
    lines = {
      'first line',
      'remove this line',
      'last line',
    },
    start = { 2, 0 },
    expect = {
      lines = {
        'first line',
        'last line',
      },
    },
  },
  {
    title = 'Join Lines',
    instruction = 'Join the next line using J',
    lines = {
      'hello',
      'world',
    },
    start = { 1, 0 },
    expect = { lines = { 'hello world' } },
  },
  {
    title = 'Replace Character',
    instruction = 'Replace c with X using r',
    lines = { 'cat' },
    start = { 1, 0 },
    expect = { lines = { 'Xat' } },
  },
  {
    title = 'Toggle Case',
    instruction = 'Toggle the case of the first character using ~',
    lines = { 'hello world' },
    start = { 1, 0 },
    expect = { lines = { 'Hello world' } },
  },

  -- ==========================================
  -- Text Objects
  -- ==========================================
  {
    title = 'Change Inner Word',
    instruction = 'Replace bad with good using ciw',
    lines = { 'one bad word' },
    start = { 1, 5 },
    expect = { lines = { 'one good word' } },
  },
  {
    title = 'Change Inside Quotes',
    instruction = 'Replace hello with world using ci"',
    lines = { 'say "hello"' },
    start = { 1, 5 },
    expect = { lines = { 'say "world"' } },
  },

  -- ==========================================
  -- Search
  -- ==========================================
  {
    title = 'Search Forward',
    instruction = 'Search for target using /target',
    lines = { 'start here, find target' },
    start = { 1, 0 },
    expect = { cursor = { 1, 18 } },
  },
  {
    title = 'Search Word',
    instruction = 'Find the next occurrence using *',
    lines = { 'echo something echo' },
    start = { 1, 0 },
    expect = { cursor = { 1, 16 } },
  },
  -- ==========================================
  -- Multi-Cursor / Multi-Line Editing
  -- ==========================================
  {
    title = 'Visual Block Insert',
    instruction = "Insert '>' at the beginning of all lines using Ctrl-v, I",
    lines = {
      'first',
      'second',
      'third',
    },
    start = { 1, 0 },
    expect = {
      lines = {
        '>first',
        '>second',
        '>third',
      },
    },
  },
  {
    title = 'Visual Block Append',
    instruction = "Append ';' to all lines using Ctrl-v, A",
    lines = {
      'first',
      'second',
      'third',
    },
    start = { 1, 4 },
    expect = {
      lines = {
        'first;',
        'second;',
        'third;',
      },
    },
  },
  {
    title = 'Column Insert',
    instruction = "Insert '-> ' at the beginning of every line using Visual Block",
    lines = {
      'apple',
      'banana',
      'cherry',
    },
    start = { 1, 0 },
    expect = {
      lines = {
        '-> apple',
        '-> banana',
        '-> cherry',
      },
    },
  },
  {
    title = 'Macro Editing',
    instruction = "Record a macro to append ';' to each line",
    lines = {
      'first',
      'second',
      'third',
    },
    start = { 1, 0 },
    expect = {
      lines = {
        'first;',
        'second;',
        'third;',
      },
    },
  },
  {
    title = 'Global Replace',
    instruction = "Replace every 'foo' with 'bar' using :%s/foo/bar/g",
    lines = {
      'foo = 1',
      'foo = 2',
      'foo = 3',
    },
    start = { 1, 0 },
    expect = {
      lines = {
        'bar = 1',
        'bar = 2',
        'bar = 3',
      },
    },
  },
  {
    title = 'Repeated Change',
    instruction = "Change the first 'old' to 'new', then repeat using .",
    lines = {
      'old value',
      'old value',
      'old value',
    },
    start = { 1, 0 },
    expect = {
      lines = {
        'new value',
        'new value',
        'new value',
      },
    },
  },
}
