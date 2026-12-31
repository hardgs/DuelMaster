-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92428405, "Soul of the Supreme King", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Pay half your LP; Special Summon 1 \"Supreme King Z-ARC\" from your Extra Deck, ignoring its Summoning conditions, but negate its effects. It is returned to the Extra Deck during the End Phase of the next turn. When your opponent activates a Spell Card or effect: You can banish this card from your GY ",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "supreme king z-arc" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "pendulum dragon", "xyz dragon", "synchro dragon", "fusion dragon" }, race = "Dragon", kind = "monster", isFusion = true, isSynchro = true, isXyz = true, isPendulum = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
