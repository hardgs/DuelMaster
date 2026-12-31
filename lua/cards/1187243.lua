-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1187243, "Tailwind of Gusto", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a \"Gusto\" monster. The equipped monster cannot be destroyed by your opponent's card effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "gusto" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card from your GY and discard 1 WIND monster; add 1 \"Gusto\" Spell/Trap from your Deck to your hand. You can activate this effect based on the Level/Rank of the equipped monster; \u{25cf} 4 or lower: Special Summon 1 \"Gusto\" monster from your Deck with a different Type than the equipped ",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { attribute = "WIND", kind = "monster" } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "5 or higher: Special Summon 1 Level 1 Tuner from your Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", level = 1, isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
