-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49604192, "Mitsurugi Tempest", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have a \"Mitsurugi\" Ritual Spell in your GY: Tribute 3 monsters whose original names are \"Ame no Murakumo no Mitsurugi\", \"Futsu no Mitama no Mitsurugi\", and \"Ame no Habakiri no Mitsurugi\"; make your opponent banish exactly 8 cards from their hand, Extra Deck, field, and/or GY.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 3, filter = { names = { "ame no murakumo no mitsurugi" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
