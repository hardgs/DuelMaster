-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85346853, "Paladin of Photon Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute this card; Special Summon 1 \"Galaxy-Eyes Photon Dragon\" from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "galaxy-eyes photon dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
