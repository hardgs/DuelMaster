-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17269895, "King's Resonance", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the turn in which your opponent has Special Summoned 10 or more monsters, neither player can activate cards or effects in response to this card's activation. Apply the following effects in sequence, based on the number of monsters your opponent Special Summoned this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: Special Summon 1 DARK Synchro Monster from your GY or banishment.", "3+: Every \"Red Dragon Archfiend\" in your Monster Zone is unaffected by your oppo", "5+: Change all your opponent's monsters to face-down Defense Position." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { attribute = "DARK", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 3 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
      end
    end,
  }
end)
