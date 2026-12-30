// GENERATED from 95506252.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(95506252, (c) => {
  c.continuous({
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by battle.",
  });
  c.ignition({
    range: ["monster"],
    description: "equip it to this card as an Equip Spell, also place the rest on the bottom of the Deck in any order.",
    operation: async (g) => {
      await kit_op(g, {
        op: "equip",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.trigger({
    event: "left_field",
    range: ["spell"],
    mandatory: true,
    description: "When the equipped monster leaves the field, destroy this card.",
    condition: (g) => {
      let uid = g.flag(g.card, "equip");
      return (((uid != null) && (g.eventCard != null)) && (g.eventCard.uid === uid));
    },
    operation: (g) => {
      g.destroy([g.card]);
    },
  });
}, { name: "Black Jack the Shadow-Armored Knight" });
