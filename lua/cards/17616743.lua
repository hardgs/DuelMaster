-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17616743, "Evil Eye Awakening", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Evil Eye\" monster from your hand or GY, or, if \"Evil Eye of Selene\" is in your Spell & Trap Zone, you can Special Summon 1 \"Evil Eye\" monster from your Deck instead.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "evil eye" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
