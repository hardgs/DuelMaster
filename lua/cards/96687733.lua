-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96687733, "Defense of the Temple", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Fusion Summon 1 EARTH Fusion Monster from your Extra Deck, using monsters from your hand or field. If you use a monster you control that mentions \"Temple of the Kings\", you can also use face-up monsters your opponent controls as material. If you control \"Temple of the Kings\": You can banish this car",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dangers of the divine" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
