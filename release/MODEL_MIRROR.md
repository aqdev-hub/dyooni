# نسخة النموذج الصوتي «العربي السريع» على مستودعنا

يُنزَّل التطبيق النموذج من إصدار GitHub التالي (يجب أن يبقى الاسم والملفان كما هما):

- Tag: `models-fastconformer-ar-v1`
- `https://github.com/aqdev-hub/dyooni/releases/download/models-fastconformer-ar-v1/model.int8.onnx`
- `https://github.com/aqdev-hub/dyooni/releases/download/models-fastconformer-ar-v1/tokens.txt`

## الخطوات
1. حمّل الملفين:
   - https://huggingface.co/krut42/voice-fastconformer-ar-ctc-int8/resolve/main/model.int8.onnx
   - https://huggingface.co/krut42/voice-fastconformer-ar-ctc-int8/resolve/main/tokens.txt
2. تحقق من البصمة (PowerShell): `Get-FileHash model.int8.onnx -Algorithm SHA256`
   يجب أن تساوي: `714fc79628cff1916194337117579167b32385dcaf70d4b525805f4fdf07913f`
   والحجم: 173,888,072 بايت.
3. GitHub ← مستودع dyooni ← Releases ← Draft a new release.
4. Choose a tag: اكتب `models-fastconformer-ar-v1` ثم Create new tag. Target: الفرع الرئيسي.
5. Title: `Arabic FastConformer model (int8, sherpa-onnx) v1`
6. Description: انسخ نص الإسناد أدناه.
7. أرفق الملفين (model.int8.onnx و tokens.txt) بنفس الاسمين بالضبط.
8. **أزل** علامة Set as the latest release (حتى لا يكون هو «آخر إصدار» للتطبيق) وفعّل Pre-release إن أردت.
9. Publish release.
10. اختبر الرابطين في المتصفح: يجب أن يبدأ تنزيل `model.int8.onnx` ويُفتح `tokens.txt`.

## نص الإسناد (Attribution — مطلوب برخصة CC-BY-4.0)
```
Arabic speech recognition model used by the Dyooni app.
Original model: NVIDIA NeMo "stt_ar_fastconformer_hybrid_large_pcd_v1.0"
(https://huggingface.co/nvidia/stt_ar_fastconformer_hybrid_large_pcd_v1.0), licensed CC-BY-4.0.
ONNX int8 conversion for sherpa-onnx: https://huggingface.co/krut42/voice-fastconformer-ar-ctc-int8
Redistributed unchanged. License: https://creativecommons.org/licenses/by/4.0/
```
