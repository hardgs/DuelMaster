-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1225009, "Arianna the Labrynth Servant", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Labrynth\" card from your Deck to your hand, except \"Arianna the Labrynth Servant\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "labrynth" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If another monster(s) leaves the field by your Normal Trap effect (except during the Damage Step): You can draw 1 card, then you can apply this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "From your hand, either Special Summon 1 Fiend monster, or Set 1 Spell/Trap." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fiend", kind = "spelltrap" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
