-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82833574, "Ars Magna Academic Arcane Apparition Acropolis", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "(This card is always treated as an \"Artmage\" card.)\nYour activated \"Medius\" monsters' effects cannot be negated. If you have a \"Power Patron\" monster in your GY: You can banish 1 Fusion, Synchro, or Xyz Monster from your GY, and declare 1 \"Ars Magna\" Link Monster Card name that has not been declared",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
