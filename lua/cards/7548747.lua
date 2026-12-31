-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7548747, "Magistus Theurgy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 \"Magistus\" monster you control; equip it with 1 \"Magistus\" monster, except a Level 4 monster, from your Extra Deck, GY, or face-up field. If you have at least 1 each \"Magistus\" Fusion, Synchro, Xyz, and Link Monsters in your GY, you can equip it with 1 non-\"Magistus\" Fusion, Synchro, Xyz, o",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "magistus" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
