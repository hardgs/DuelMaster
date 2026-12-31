-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10723472, "Burning Soul", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Level 8 or higher Synchro Monster: Add 1 card from your GY to your hand, except \"Burning Soul\", then, immediately after this effect resolves, Synchro Summon using monsters you control as material. For the rest of this turn after this card resolves, your opponent cannot target Synchr",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
