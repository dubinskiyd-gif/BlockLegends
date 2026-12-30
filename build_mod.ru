<details>
<summary><b>📦 Нажми, чтобы открыть код автоматического сборщика мода</b></summary>

```python
from pathlib import Path
import urllib.request
import subprocess
import zipfile
import json
import struct
import zlib
import shutil

ROOT = Path(__file__).resolve().parent
PROJECT = ROOT / "BlockLegendsProject"
PROJECT.mkdir(exist_ok=True)

FORGE = "1.20.1-47.3.0"

URL = (
    "https://maven.minecraftforge.net/net/minecraftforge/"
    f"forge/{FORGE}/forge-{FORGE}-mdk.zip"
)

print("=== BLOCK LEGENDS 1.0 ===")

if not (PROJECT / "gradlew.bat").exists():
    print("Скачивание Forge MDK...")
    archive = ROOT / "forge-mdk.zip"
    urllib.request.urlretrieve(URL, archive)

    with zipfile.ZipFile(archive) as z:
        z.extractall(PROJECT)

def write(path, text):
    path = PROJECT / path
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")

def write_json(path, data):
    write(
        path,
        json.dumps(data, ensure_ascii=False, indent=2)
    )

props = PROJECT / "gradle.properties"
text = props.read_text(encoding="utf-8")

settings = {
    "mod_id": "blocklegends",
    "mod_name": "Block Legends",
    "mod_license": "MIT",
    "mod_version": "1.0",
    "mod_group_id": "com.blocklegends",
    "mod_authors": "Block Legends Team",
    "mod_description": "Magical weapons and artifacts"
}

lines = []

for line in text.splitlines():
    key = line.split("=", 1)[0]

    if key in settings:
        line = key + "=" + settings[key]

    lines.append(line)

props.write_text("\n".join(lines) + "\n", encoding="utf-8")

example = PROJECT / "src/main/java/com/example/examplemod"

if example.exists():
    shutil.rmtree(example)

write(
    "src/main/resources/META-INF/mods.toml",
    '''
modLoader="javafml"
loaderVersion="[47,)"
license="MIT"

[[mods]]
modId="blocklegends"
version="1.0"
displayName="Block Legends"
authors="Block Legends Team"
description="Magical weapons and artifacts made from blocks."

[[dependencies.blocklegends]]
modId="forge"
mandatory=true
versionRange="[47,)"
ordering="NONE"
side="BOTH"

[[dependencies.blocklegends]]
modId="minecraft"
mandatory=true
versionRange="[1.20.1,1.21)"
ordering="NONE"
side="BOTH"
'''
)

write_json(
    "src/main/resources/pack.mcmeta",
    {
        "pack": {
            "pack_format": 15,
            "description": "Block Legends resources"
        }
    }
)

# ID, блок, уровень, цвет, меч, амулет,
# способность меча, способность амулета

items = [
    (
        "stone", "cobblestone", 1, "969696",
        "Каменный разрушитель",
        "Каменный амулет",
        "Ударная волна",
        "Сопротивление"
    ),
    (
        "forest", "oak_log", 1, "68B34E",
        "Лесной клинок",
        "Лесной амулет",
        "Восстановление здоровья",
        "Регенерация"
    ),
    (
        "copper", "copper_block", 2, "E58352",
        "Медный проводник",
        "Медный амулет",
        "Электрический разряд",
        "Скорость"
    ),
    (
        "iron", "iron_block", 2, "D9E2EC",
        "Железный крушитель",
        "Железный амулет",
        "Оглушающий удар",
        "Усиленная защита"
    ),
    (
        "gold", "gold_block", 3, "FFD329",
        "Солнечный меч",
        "Золотой амулет",
        "Огненная волна",
        "Огнестойкость"
    ),
    (
        "lapis", "lapis_block", 3, "365EFF",
        "Клинок чародея",
        "Лазуритовый амулет",
        "Магическое замедление",
        "Ночное зрение"
    ),
    (
        "emerald", "emerald_block", 4, "22F68A",
        "Изумрудный защитник",
        "Изумрудный амулет",
        "Поглощение здоровья",
        "Дополнительные сердца"
    ),
    (
        "diamond", "diamond_block", 4, "42F5ED",
        "Алмазный рассекатель",
        "Алмазный амулет",
        "Алмазный взрыв",
        "Сила"
    ),
    (
        "obsidian", "obsidian", 5, "8547DD",
        "Клинок пустоты",
        "Обсидиановый амулет",
        "Притяжение противников",
        "Невидимость"
    ),
    (
        "ancient", "ancient_debris", 5, "C6694C",
        "Клинок древних",
        "Древний амулет",
        "Адское пламя",
        "Огнестойкость и сила"
    ),
    (
        "netherite", "netherite_block", 6, "FF3452",
        "Пожиратель миров",
        "Незеритовый амулет",
        "Разрушительная волна",
        "Сила и сопротивление"
    ),
    (
        "divine", "beacon", 7, "FFF4A3",
        "Божественный клинок",
        "Божественный амулет",
        "Небесное возмездие",
        "Божественное усиление"
    )
]

# Генератор PNG-текстур без дополнительных библиотек.

sword_pixels = [
    ".............##.",
    "............#L#.",
    "...........#LC#.",
    "..........#LCD#.",
    ".........#LCD#..",
    "........#LCD#...",
    "...##..#LCD#....",
    "...#G##LCD#.....",
    "....#G#CD#......",
    ".....#GG#.......",
    "....#B#GG##.....",
    "...#B#..#G#.....",
    "..#B#....##.....",
    ".#G#............",
    ".##.............",
    "................"
]

amulet_pixels = [
    "...##......##...",
    "..#G#......#G#..",
    "..#G#......#G#..",
    "...#G#....#G#...",
    "....#G#..#G#....",
    ".....#GGGG#.....",
    "......#GG#......",
    ".....##GG##.....",
    "....#GGGGGG#....",
    "...#GLCCCCDG#...",
    "...#GLCCCCDG#...",
    "...#GCCCCDDG#...",
    "....#GCDDDG#....",
    ".....#GGGG#.....",
    "......####......",
    "................"
]

def png_chunk(kind, data):
    return (
        struct.pack(">I", len(data))
        + kind
        + data
        + struct.pack(">I", zlib.crc32(kind + data))
    )

def make_texture(name, color, pixels):
    rgb = bytes.fromhex(color)

    def shade(multiplier):
        return bytes(
            min(255, int(c * multiplier)) for c in rgb
        ) + b"\xff"

    palette = {
        ".": bytes([0, 0, 0, 0]),
        "#": bytes([31, 22, 44, 255]),
        "G": bytes([255, 187, 57, 255]),
        "B": bytes([125, 66, 40, 255]),
        "L": bytes(
            min(255, int(c * 0.5 + 127)) for c in rgb
        ) + b"\xff",
        "C": shade(1),
        "D": shade(0.62)
    }

    raw = b""

    for row in pixels:
        row = row.ljust(16, ".")[:16]
        raw += b"\x00"
        raw += b"".join(palette[c] for c in row)

    data = b"\x89PNG\r\n\x1a\n"

    data += png_chunk(
        b"IHDR",
        struct.pack(">IIBBBBB", 16, 16, 8, 6, 0, 0, 0)
    )

    data += png_chunk(b"IDAT", zlib.compress(raw))
    data += png_chunk(b"IEND", b"")

    path = (
        PROJECT
        / "src/main/resources/assets/blocklegends/textures/item"
        / (name + ".png")
    )

    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)

assets = "src/main/resources/assets/blocklegends"
data_path = "src/main/resources/data/blocklegends"

lang = {
    "blocklegends.rarity.1": "Обычная",
    "blocklegends.rarity.2": "Необычная",
    "blocklegends.rarity.3": "Редкая",
    "blocklegends.rarity.4": "Эпическая",
    "blocklegends.rarity.5": "Легендарная",
    "blocklegends.rarity.6": "Мифическая",
    "blocklegends.rarity.7": "Божественная",
    "blocklegends.use": "[ПКМ] Активировать",
    "blocklegends.cooldown": "Перезарядка: %s сек.",
    "blocklegends.radius": "Радиус: %s блоков",
    "blocklegends.damage": "Урон способности: %s"
}

registrations = []

for material, block, rank, color, sword, amulet, power, buff in items:

    registrations.append(
        f'        register("{material}", {rank});'
    )

    for kind in ["sword", "amulet"]:
        name = material + "_" + kind
        is_sword = kind == "sword"

        lang["item.blocklegends." + name] = (
            sword if is_sword else amulet
        )

        lang["ability.blocklegends." + name] = (
            power if is_sword else buff
        )

        make_texture(
            name,
            color,
            sword_pixels if is_sword else amulet_pixels
        )

        write_json(
            f"{assets}/models/item/{name}.json",
            {
                "parent": (
                    "minecraft:item/handheld"
                    if is_sword
                    else "minecraft:item/generated"
                ),
                "textures": {
                    "layer0": "blocklegends:item/" + name
                }
            }
        )

        if is_sword:
            recipe = {
                "type": "minecraft:crafting_shaped",
                "pattern": ["B", "B", "S"],
                "key": {
                    "B": {"item": "minecraft:" + block},
                    "S": {"item": "minecraft:stick"}
                },
                "result": {
                    "item": "blocklegends:" + name
                }
            }
        else:
            recipe = {
                "type": "minecraft:crafting_shaped",
                "pattern": [" S ", "SBS", " A "],
                "key": {
                    "B": {"item": "minecraft:" + block},
                    "S": {"item": "minecraft:string"},
                    "A": {"item": "minecraft:amethyst_shard"}
                },
                "result": {
                    "item": "blocklegends:" + name
                }
            }

        write_json(
            f"{data_path}/recipes/{name}.json",
            recipe
        )

write_json(f"{assets}/lang/ru_ru.json", lang)
write_json(f"{assets}/lang/en_us.json", lang)

java = r'''
package com.blocklegends;

import java.util.List;
import java.util.ArrayList;

import net.minecraft.ChatFormatting;
import net.minecraft.network.chat.Component;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.core.particles.SimpleParticleType;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResultHolder;
import net.minecraft.world.effect.MobEffect;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.monster.Enemy;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.*;
import net.minecraft.world.level.Level;

import net.minecraftforge.event.BuildCreativeModeTabContentsEvent;
import net.minecraftforge.eventbus.api.IEventBus;
import net.minecraftforge.fml.common.Mod;
import net.minecraftforge.fml.javafmlmod.FMLJavaModLoadingContext;
import net.minecraftforge.registries.DeferredRegister;
import net.minecraftforge.registries.ForgeRegistries;
import net.minecraftforge.registries.RegistryObject;

@Mod(BlockLegends.ID)
public class BlockLegends {

    public static final String ID = "blocklegends";

    public static final DeferredRegister<Item> ITEMS =
        DeferredRegister.create(ForgeRegistries.ITEMS, ID);

    private static final List<RegistryObject<Item>> ALL =
        new ArrayList<>();

    static {
__REGISTRATIONS__
    }

    private static void register(String material, int rank) {

        ALL.add(ITEMS.register(
            material + "_sword",
            () -> new LegendSword(material, rank)
        ));

        ALL.add(ITEMS.register(
            material + "_amulet",
            () -> new LegendAmulet(material, rank)
        ));
    }

    public BlockLegends() {

        IEventBus bus = FMLJavaModLoadingContext
            .get().getModEventBus();

        ITEMS.register(bus);
        bus.addListener(this::creative);
    }

    private void creative(BuildCreativeModeTabContentsEvent event) {

        if (event.getTabKey().equals(CreativeModeTabs.COMBAT)) {
            for (RegistryObject<Item> item : ALL) {
                event.accept(item.get());
            }
        }
    }

    private static ChatFormatting color(int rank) {

        return switch (rank) {
            case 1 -> ChatFormatting.WHITE;
            case 2 -> ChatFormatting.GREEN;
            case 3 -> ChatFormatting.BLUE;
            case 4 -> ChatFormatting.LIGHT_PURPLE;
            case 5 -> ChatFormatting.GOLD;
            case 6 -> ChatFormatting.RED;
            default -> ChatFormatting.AQUA;
        };
    }

    private static void tooltip(
        List<Component> lines,
        String material,
        int rank,
        boolean sword
    ) {
        lines.add(
            Component.translatable(
                "blocklegends.rarity." + rank
            ).withStyle(color(rank))
        );

        String type = sword ? "_sword" : "_amulet";

        lines.add(
            Component.translatable(
                "ability.blocklegends." + material + type
            ).withStyle(ChatFormatting.GOLD)
        );

        if (sword) {

            lines.add(
                Component.translatable(
                    "blocklegends.damage",
                    rank * 4
                ).withStyle(ChatFormatting.RED)
            );

            lines.add(
                Component.translatable(
                    "blocklegends.radius",
                    rank + 4
                ).withStyle(ChatFormatting.AQUA)
            );
        }

        lines.add(
            Component.translatable(
                "blocklegends.cooldown",
                sword ? 16 - rank : 45 - rank * 2
            ).withStyle(ChatFormatting.GRAY)
        );

        lines.add(
            Component.translatable(
                "blocklegends.use"
            ).withStyle(ChatFormatting.YELLOW)
        );
    }

    private static void effect(
        LivingEntity target,
        MobEffect effect,
        int ticks,
        int strength
    ) {
        target.addEffect(
            new MobEffectInstance(
                effect, ticks, strength
            )
        );
    }

    private static SimpleParticleType particles(String material) {

        return switch (material) {
            case "forest" -> ParticleTypes.HAPPY_VILLAGER;
            case "copper" -> ParticleTypes.ELECTRIC_SPARK;
            case "gold", "ancient" -> ParticleTypes.FLAME;
            case "lapis" -> ParticleTypes.ENCHANT;
            case "emerald" -> ParticleTypes.HEART;
            case "diamond" -> ParticleTypes.END_ROD;
            case "obsidian" -> ParticleTypes.PORTAL;
            case "netherite" -> ParticleTypes.SOUL_FIRE_FLAME;
            case "divine" -> ParticleTypes.TOTEM_OF_UNDYING;
            default -> ParticleTypes.CRIT;
        };
    }

    private static void animate(
        ServerLevel level,
        Player player,
        String material,
        int rank
    ) {

        SimpleParticleType particle = particles(material);

        double radius = 1.5 + rank * 0.4;

        for (int i = 0; i < 40; i++) {

            double angle = Math.PI * 2 * i / 40;

            level.sendParticles(
                particle,
                player.getX() + Math.cos(angle) * radius,
                player.getY() + 0.5,
                player.getZ() + Math.sin(angle) * radius,
                3,
                0.12, 0.30, 0.12,
                0.06
            );
        }

        level.playSound(
            null,
            player.getX(),
            player.getY(),
            player.getZ(),
            SoundEvents.EVOKER_CAST_SPELL,
            SoundSource.PLAYERS,
            1.0F,
            0.75F + rank * 0.1F
        );
    }

    public static class LegendSword extends SwordItem {

        private final String material;
        private final int rank;

        public LegendSword(String material, int rank) {

            super(
                Tiers.WOOD,
                2 + rank * 2,
                -2.4F,
                new Item.Properties()
                    .durability(250 + rank * rank * 100)
            );

            this.material = material;
            this.rank = rank;
        }

        @Override
        public boolean isFoil(ItemStack stack) {
            return rank >= 4 || super.isFoil(stack);
        }

        @Override
        public Component getName(ItemStack stack) {
            return super.getName(stack)
                .copy().withStyle(color(rank));
        }

        @Override
        public void appendHoverText(
            ItemStack stack,
            Level level,
            List<Component> lines,
            TooltipFlag flag
        ) {
            tooltip(lines, material, rank, true);
        }

        @Override
        public InteractionResultHolder<ItemStack> use(
            Level level,
            Player player,
            InteractionHand hand
        ) {

            ItemStack stack = player.getItemInHand(hand);

            if (player.getCooldowns().isOnCooldown(this)) {
                return InteractionResultHolder.fail(stack);
            }

            if (level instanceof ServerLevel server) {

                int radius = rank + 4;

                animate(server, player, material, rank);

                if (material.equals("forest")) {
                    player.heal(4.0F);
                }

                List<LivingEntity> targets =
                    level.getEntitiesOfClass(
                        LivingEntity.class,
                        player.getBoundingBox().inflate(radius),
                        entity ->
                            entity instanceof Enemy
                            && entity.isAlive()
                            && entity.distanceToSqr(player)
                                <= radius * radius
                    );

                int successfulHits = 0;

                for (LivingEntity target : targets) {

                    boolean hit = target.hurt(
                        level.damageSources().playerAttack(player),
                        rank * 4.0F
                    );

                    if (!hit) {
                        continue;
                    }

                    successfulHits++;

                    server.sendParticles(
                        particles(material),
                        target.getX(),
                        target.getY() + 1,
                        target.getZ(),
                        15,
                        0.4, 0.6, 0.4,
                        0.1
                    );

                    switch (material) {

                        case "stone" -> target.knockback(
                            1.2,
                            player.getX() - target.getX(),
                            player.getZ() - target.getZ()
                        );

                        case "copper" -> {
                            effect(
                                target,
                                MobEffects.MOVEMENT_SLOWDOWN,
                                60, 3
                            );

                            effect(
                                target,
                                MobEffects.WEAKNESS,
                                100, 1
                            );
                        }

                        case "iron" -> {
                            effect(
                                target,
                                MobEffects.MOVEMENT_SLOWDOWN,
                                80, 5
                            );

                            effect(
                                target,
                                MobEffects.WEAKNESS,
                                80, 2
                            );
                        }

                        case "gold" ->
                            target.setSecondsOnFire(6);

                        case "lapis" -> {
                            effect(
                                target,
                                MobEffects.MOVEMENT_SLOWDOWN,
                                160, 4
                            );

                            effect(
                                target,
                                MobEffects.WEAKNESS,
                                160, 1
                            );
                        }

                        case "diamond" -> {
                            target.knockback(
                                2.2,
                                player.getX() - target.getX(),
                                player.getZ() - target.getZ()
                            );

                            effect(
                                target,
                                MobEffects.GLOWING,
                                120, 0
                            );
                        }

                        case "obsidian" -> {

                            double dx =
                                player.getX() - target.getX();

                            double dz =
                                player.getZ() - target.getZ();

                            target.push(
                                dx * 0.22,
                                0.25,
                                dz * 0.22
                            );

                            target.hurtMarked = true;
                        }

                        case "ancient" -> {
                            target.setSecondsOnFire(12);

                            effect(
                                target,
                                MobEffects.WEAKNESS,
                                120, 2
                            );
                        }

                        case "netherite" -> {
                            effect(
                                target,
                                MobEffects.WITHER,
                                100, 1
                            );

                            target.knockback(
                                2.5,
                                player.getX() - target.getX(),
                                player.getZ() - target.getZ()
                            );
                        }

                        case "divine" -> {

                            target.setSecondsOnFire(10);

                            effect(
                                target,
                                MobEffects.LEVITATION,
                                50, 1
                            );

                            server.sendParticles(
                                ParticleTypes.END_ROD,
                                target.getX(),
                                target.getY() + 2,
                                target.getZ(),
                                50,
                                0.2, 2.0, 0.2,
                                0.1
                            );
                        }
                    }
                }

                if (material.equals("emerald")) {
                    player.heal(
                        Math.min(10.0F, successfulHits * 2.0F)
                    );
                }

                if (material.equals("divine")) {

                    player.heal(8.0F);

                    effect(
                        player,
                        MobEffects.DAMAGE_RESISTANCE,
                        120, 1
                    );
                }

                player.getCooldowns().addCooldown(
                    this,
                    (16 - rank) * 20
                );

                stack.hurtAndBreak(
                    2,
                    player,
                    owner -> owner.broadcastBreakEvent(hand)
                );
            }

            return InteractionResultHolder.sidedSuccess(
                stack,
                level.isClientSide
            );
        }
    }

    public static class LegendAmulet extends Item {

        private final String material;
        private final int rank;

        public LegendAmulet(String material, int rank) {

            super(
                new Item.Properties()
                    .durability(40 + rank * 25)
            );

            this.material = material;
            this.rank = rank;
        }

        @Override
        public boolean isFoil(ItemStack stack) {
            return true;
        }

        @Override
        public Component getName(ItemStack stack) {
            return super.getName(stack)
                .copy().withStyle(color(rank));
        }

        @Override
        public void appendHoverText(
            ItemStack stack,
            Level level,
            List<Component> lines,
            TooltipFlag flag
        ) {
            tooltip(lines, material, rank, false);
        }

        @Override
        public InteractionResultHolder<ItemStack> use(
            Level level,
            Player player,
            InteractionHand hand
        ) {

            ItemStack stack = player.getItemInHand(hand);

            if (player.getCooldowns().isOnCooldown(this)) {
                return InteractionResultHolder.fail(stack);
            }

            if (level instanceof ServerLevel server) {

                animate(server, player, material, rank);

                int duration = (10 + rank * 3) * 20;

                switch (material) {

                    case "stone" -> effect(
                        player,
                        MobEffects.DAMAGE_RESISTANCE,
                        duration, 0
                    );

                    case "forest" -> effect(
                        player,
                        MobEffects.REGENERATION,
                        duration, 0
                    );

                    case "copper" -> effect(
                        player,
                        MobEffects.MOVEMENT_SPEED,
                        duration, 1
                    );

                    case "iron" -> effect(
                        player,
                        MobEffects.DAMAGE_RESISTANCE,
                        duration, 1
                    );

                    case "gold" -> effect(
                        player,
                        MobEffects.FIRE_RESISTANCE,
                        duration * 2, 0
                    );

                    case "lapis" -> effect(
                        player,
                        MobEffects.NIGHT_VISION,
                        duration * 3, 0
                    );

                    case "emerald" -> effect(
                        player,
                        MobEffects.ABSORPTION,
                        duration, 2
                    );

                    case "diamond" -> effect(
                        player,
                        MobEffects.DAMAGE_BOOST,
                        duration, 1
                    );

                    case "obsidian" -> effect(
                        player,
                        MobEffects.INVISIBILITY,
                        duration, 0
                    );

                    case "ancient" -> {

                        effect(
                            player,
                            MobEffects.FIRE_RESISTANCE,
                            duration * 2, 0
                        );

                        effect(
                            player,
                            MobEffects.DAMAGE_BOOST,
                            duration, 1
                        );
                    }

                    case "netherite" -> {

                        effect(
                            player,
                            MobEffects.DAMAGE_BOOST,
                            duration, 2
                        );

                        effect(
                            player,
                            MobEffects.DAMAGE_RESISTANCE,
                            duration, 1
                        );
                    }

                    case "divine" -> {

                        effect(
                            player,
                            MobEffects.DAMAGE_BOOST,
                            duration, 2
                        );

                        effect(
                            player,
                            MobEffects.DAMAGE_RESISTANCE,
                            duration, 2
                        );

                        effect(
                            player,
                            MobEffects.REGENERATION,
                            duration, 1
                        );

                        effect(
                            player,
                            MobEffects.MOVEMENT_SPEED,
                            duration, 2
                        );

                        effect(
                            player,
                            MobEffects.FIRE_RESISTANCE,
                            duration, 0
                        );

                        effect(
                            player,
                            MobEffects.ABSORPTION,
                            duration, 3
                        );
                    }
                }

                player.getCooldowns().addCooldown(
                    this,
                    (45 - rank * 2) * 20
                );

                stack.hurtAndBreak(
                    1,
                    player,
                    owner -> owner.broadcastBreakEvent(hand)
                );
            }

            return InteractionResultHolder.sidedSuccess(
                stack,
                level.isClientSide
            );
        }
    }
}
'''

java = java.replace(
    "__REGISTRATIONS__",
    "\n".join(registrations)
)

write(
    "src/main/java/com/blocklegends/BlockLegends.java",
    java
)

print("Создано 24 предмета.")
print("Созданы текстуры и рецепты.")
print("Начинается сборка Forge-мода...")

result = subprocess.run(
    ["cmd.exe", "/d", "/c", "gradlew.bat", "build"],
    cwd=PROJECT
)

if result.returncode == 0:

    jars = [
        file
        for file in (PROJECT / "build/libs").glob("*.jar")
        if not file.name.endswith(
            ("-sources.jar", "-javadoc.jar")
        )
    ]

    if jars:
        output = ROOT / "BlockLegends-1.0.jar"
        shutil.copy2(jars[0], output)

        print()
        print("================================")
        print("МОД УСПЕШНО СОБРАН!")
        print("Файл:", output)
        print("================================")
    else:
        print("Сборка завершена, но JAR не найден.")
else:
    print("Ошибка сборки. Проверь сообщения Gradle.")

input("Нажми Enter для выхода...")
```

</details>
