#pragma once
#ifdef __cplusplus
extern "C" {
#endif
void FR3SetNoClip(bool enabled);
void FR3SetSpeedHack(bool enabled, float multiplier);
void FR3SetAutoPowerups(bool enabled);
bool FR3RuntimeReady(void);
#ifdef __cplusplus
}
#endif
