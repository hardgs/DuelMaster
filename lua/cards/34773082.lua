-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34773082, "Frightfur Patchwork", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Edge Imp\" monster and 1 \"Polymerization\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "edge imp", "polymerization" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
