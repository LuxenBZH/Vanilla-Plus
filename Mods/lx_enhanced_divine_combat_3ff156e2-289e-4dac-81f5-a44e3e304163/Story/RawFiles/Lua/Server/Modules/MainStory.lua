local _EliteEnemies = {
    ["03e6345f-1bd3-403c-80e2-a443a74f6349"] = "Bishop Alexandar",
    ["69b951dc-55a4-44b8-a2d5-5efedbd7d572"] = "Dallis, the Hammer",
    ["d783285f-d3be-4cba-8333-db8976cef182"] = "Windego",
    ["358ba541-0710-43be-8263-87afe1a8d9b5"] = "Cloaked Figure",
    ["84758f75-01a3-4cce-9922-f42ffc4afddd"] = "Camp Boss Griff",
    ["1d1c0ba0-a91e-4927-af79-6d8d27e0646b"] = "Kniles the Flenser",
    ["838283f5-a45f-4892-a4ac-fae2f99d4de0"] = "Djinn",
    ["050fbbf9-3fc9-40cd-9cbb-43b4b3754a5e"] = "Sadha",
    ["bfa3e903-78ab-46aa-9a95-54fb956eb2b3"] = "The Advocate",
    ["69c31947-b004-44aa-b856-2a9a96ff218a"] = "Tovah",
    ["d07e0f6b-c473-47f2-9d1c-e1f6f0ef61af"] = "The Sallow Man",
    ["787c6c4a-6e5a-4044-9616-27e21e5a171e"] = "The Shadow Prince",
    ["d4064352-33f9-49df-b208-09fd822d2270"] = "Brahmos the Wanderer",
    ["83083470-c543-45b3-ac8a-108df0daca8d"] = "The Doctor",
    ["4014aee0-56f1-47e0-a8eb-89c4b5a1da83"] = "Radeka the Witch",
    ["ba6d2b58-c978-4ce9-a99b-3aef542dd2e7"] = "Septa the Ineffable",
    ["c099caa6-1938-4b4f-9365-d0881c611e71"] = "Slane the Winter Dragon",
    ["7dcf3cc2-d015-4aff-9949-71fc539fcc73"] = "Voidwoken Drillworm",
    ["b201a72c-8ead-4bbf-8612-fcd8c0944e52"] = "Hannag",
    ["48ee51f8-8691-4838-b1e6-ac7c1cec4aa4"] = "Hannag Reborn",
    ["ef0adba7-2471-4972-9feb-ceb4c7547141"] = "Harbinger of Doom",
    ["8fe2d805-39b6-42ad-a5ef-bc0b9d647466"] = "Lamenting Abomination",
    ["8e58abc6-1010-4e67-97b2-b9686586e784"] = "Lohar",
    ["b1bdd004-a286-4ad5-9826-a763d672b2a7"] = "Magister Reimond",
    ["d46ade3f-f786-4fcc-975c-361a106f2853"] = "Mordus",
    ["5362d05e-1cb2-451f-9f5a-69078100a01b"] = "Mordus'Akaim",
    ["019e266d-2d45-4818-a778-2cebffdcd743"] = "Rajjarima",
    ["6fffadfe-b2a8-4e12-a664-ba84c0b0a3a3"] = "Roost Alon",
    ["522b8095-b539-4a82-84f3-bf8e5a74dfe4"] = "Ryker",
    ["b844294c-62c2-4ff8-82f1-f874b9e4352d"] = "The Eternal Aetera",
    ["c963ad5d-72f7-4c0e-8f08-910ffe11a0a3"] = "The Great Guardian",
    ["52f20922-7b22-4d47-90f7-83172f21fe3b"] = "Isbeil",
    ["5136657b-5d75-409f-814c-0eee4ff3913d"] = "Karon",
    ["192521f2-0889-4e29-aa49-705c943aa024"] = "Loic the Immaculate",
    ["3e6ead7d-dd35-4f9d-985e-af2de0d76d28"] = "Lord Linder Kemm",
    ["4e0ae8f0-e5c2-425c-989e-0f0a450b62e3"] = "Mael'thaeras",
    ["0b0b9920-64e4-4b29-b465-0c578916a099"] = "Thorny Suncaller",
    ["62d0ca66-b6db-4a10-a457-effe0b64aca0"] = "Lucian the Divine",
}

Ext.Osiris.RegisterListener("ObjectEnteredCombat", 2, "after", function(object, _)
    if Ext.Utils.GetDifficulty() > 2 then
        if _EliteEnemies[GetUUID(object)] then
            ApplyStatus(object, "LX_MOMENTUM", -1, 1, object)
            ApplyStatus(object, "LX_LINGERING", -1, 1, object)
        end
    end
end)

Ext.Osiris.RegisterListener("ItemTemplateAddedToCharacter", 3, "after", function(template, item, character)
    if Ext.Utils.GetDifficulty() > 2 and template == "Quest_Resurrection_Idol_Inert_79a029d2-57fd-4330-b41f-5deebdfe6e05" then
        ItemDestroy(item)
        CharacterStatusText(character, "<font color=#ff0000>The idol crumbled in pieces!</font>") --TODO: translated key
    end
end)