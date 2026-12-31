-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32138660, "Reptilianne Melusine", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card was Synchro Summoned using only Reptile monsters as material, it cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ race = "Reptile", kind = "monster" }, t, g) end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per Chain, when your opponent activates a monster effect, except during the Damage Step (Quick Effect): You can target 1 face-up monster your opponent controls; change its ATK to 0.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this Synchro Summoned card you control is sent to your GY by an opponent's card: You can add 1 Reptile monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Reptile", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
