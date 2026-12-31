-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89899996, "D - Spirit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 1 Level 4 or lower \"Destiny HERO\" monster from your hand. You must not control any face-up \"Destiny HERO\" monsters to activate and to resolve this effect.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "destiny hero" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
