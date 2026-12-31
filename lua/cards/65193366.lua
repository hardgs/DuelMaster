-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65193366, "Spiritual Beast Tamer Winda", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card in its owner's possession is destroyed by an opponent's card (by battle or card effect): You can Special Summon 1 \"Ritual Beast\" monster from your Deck or Extra Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "ritual beast" }, race = "Beast", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
