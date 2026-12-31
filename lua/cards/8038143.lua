-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8038143, "Tachyon Transmigration", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "If you control a \"Galaxy-Eyes\" monster: Negate the activations of your opponent's Spell/Trap Cards and monster effects activated before this card in this Chain, and if you do, shuffle the negated cards on the field into the Deck. If you control a \"Galaxy-Eyes Tachyon Dragon\" monster, you can activat",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
