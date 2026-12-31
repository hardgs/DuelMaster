-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36841733, "Elemental HERO Grandmerge", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle: You can Tribute this card; Special Summon 1 \"Elemental HERO\" Fusion Monster from your Extra Deck, ignoring its Summoning conditions, but it cannot attack monsters with an equal or lower Level than it.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "elemental hero" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
