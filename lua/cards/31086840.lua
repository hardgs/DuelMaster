-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31086840, "Number 69: Heraldry Crest - Shatter Stream", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(Transfer its materials to this card.) When your opponent activates a monster effect on the field, or an opponent's monster declares an attack (Quick Effect): You can Special Summon from your Extra Deck, 1 \"Number 69: Heraldry Crest - Dark Matter Demolition\" by using this face-up card you control as",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
