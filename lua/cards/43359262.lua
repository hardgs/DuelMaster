-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43359262, "Sergeant Electro", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Set card in your opponent's Spell & Trap Zone; while this card is face-up on the field, its target(s) cannot be activated.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap", faceUp = false } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
