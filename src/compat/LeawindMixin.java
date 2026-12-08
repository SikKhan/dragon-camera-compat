package compat;
import net.minecraft.client.Minecraft;
import net.minecraft.world.entity.Entity;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;
@Mixin(targets="com.github.leawind.thirdperson.ThirdPerson", remap=false)
public abstract class LeawindMixin {
    @Inject(method="isAvailable", at=@At("HEAD"), cancellable=true, remap=false)
    private static void dragonCameraCompat$disableWhileMounted(CallbackInfoReturnable<Boolean> result) {
        var player = Minecraft.getInstance().player;
        Entity vehicle = player == null ? null : player.getVehicle();
        if (vehicle == null) return;
        for (Class<?> type = vehicle.getClass(); type != null; type = type.getSuperclass()) {
            if (type.getName().equals("net.magister.bookofdragons.entity.base.dragon.DragonBase")) {
                result.setReturnValue(false);
                return;
            }
        }
    }
}
