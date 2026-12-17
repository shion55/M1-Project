using DG.Tweening;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public sealed class VoiceIllustration : MonoBehaviour
{
    private static Sprite disk, ring;
    private static Material membrane;
    private static readonly Color Ink = M1Palette.Ink;
    private Tween loop;
    private System.Action<float> draw;

    private static Sprite Surface(ref Sprite cache, int size, System.Func<float,float,float,Color> shade)
    {
        if (cache != null) return cache;
        var texture = new Texture2D(size, size, TextureFormat.RGBA32, true);
        texture.wrapMode = TextureWrapMode.Clamp;
        var pixels = new Color32[size * size];
        for (int i = 0; i < pixels.Length; i++)
        {
            float x = (i % size + .5f) * 2 / size - 1;
            float y = (i / size + .5f) * 2 / size - 1;
            float r = Mathf.Sqrt(x*x + y*y);
            Color c = shade(x,y,r);
            c.a *= Mathf.Clamp01((1-r)*size*.5f);
            pixels[i] = c;
        }
        texture.SetPixels32(pixels);
        texture.Apply(true,true);
        return cache = Sprite.Create(texture, new Rect(0,0,size,size), Vector2.one*.5f, 100, 0, SpriteMeshType.FullRect);
    }

    // A shared, mipmapped field keeps the shader to two moving texture samples.
    internal static Material Membrane()
    {
        if (membrane != null) return membrane;
        const int size = 128;
        var mist = new Texture2D(size,size,TextureFormat.RGBA32,true,true);
        var pixels = new Color32[size*size];
        for (int i=0;i<pixels.Length;i++)
        {
            float x = (i%size)*5f/size, y = (i/size)*5f/size;
            float n = .71f*Mathf.PerlinNoise(x,y) + .21f*Mathf.PerlinNoise(2*x,2*y)
                + .08f*Mathf.PerlinNoise(4*x,4*y);
            pixels[i] = Color.white * Mathf.Clamp01(.5f+(n-.5f)*1.65f);
        }
        mist.SetPixels32(pixels);
        mist.Apply(true,true);
        membrane = new Material(Resources.Load<Shader>("VoiceMembrane"));
        membrane.SetTexture("_Mist",mist);
        membrane.SetVector("_ButtonLight",M1Palette.ButtonLight);
        membrane.SetVector("_ButtonMid",M1Palette.ButtonMid);
        membrane.SetVector("_ButtonShade",M1Palette.ButtonShade);
        membrane.SetVector("_Pressed",M1Palette.Pressed);
        membrane.SetVector("_Light",M1Palette.Light);
        membrane.SetVector("_Middle",M1Palette.Middle);
        membrane.SetVector("_Shadow",M1Palette.Shadow);
        return membrane;
    }

    internal static RectTransform Rect(Transform parent, string name, float x, float y, float w, float h)
    {
        var rt = (RectTransform)new GameObject(name, typeof(RectTransform)).transform;
        rt.SetParent(parent,false);
        rt.anchorMin = rt.anchorMax = new Vector2(x,y);
        rt.sizeDelta = new Vector2(w,h);
        return rt;
    }

    private static Image Shape(Transform parent, string name, float w, float h, Sprite sprite, Color color)
    {
        var image = Rect(parent,name,.5f,.5f,w,h).gameObject.AddComponent<Image>();
        image.sprite = sprite;
        image.color = color;
        image.raycastTarget = false;
        return image;
    }

    internal static Image Orb(Transform parent, float size, float phase = .5f, float opacity = 1)
    {
        var image = Shape(parent,"Voice",size,size,null,new Color(phase,1,1,opacity));
        image.material = Membrane();
        return image;
    }

    internal static Sprite Disk => Surface(ref disk,512,(_,_,_)=>Color.white);

    internal static Image Circle(Transform parent, float size, Color color) =>
        Shape(parent,"Circle",size,size,Disk,color);

    internal static Image Ring(Transform parent, float size) =>
        Shape(parent,"Wave",size,size,Surface(ref ring,512,(_,_,r)=>
            new Color(1,1,1,Mathf.Clamp01((r-.982f)*240))),M1Palette.Pressed);

    private void OnEnable()
    {
        if (draw == null) return;
        draw(0);
        loop = DOVirtual.Float(0,2*Mathf.PI,14,t=>draw(t)).SetEase(Ease.Linear).SetLoops(-1,LoopType.Incremental).SetUpdate(true);
    }

    private void OnDisable() => loop?.Kill();

    public static void AddVoices(Transform parent)
    {
        var layer = Rect(parent,"Earlier voices",.5f,.76f,0,0);
        layer.anchorMin = new Vector2(.12f,.661f);
        layer.anchorMax = new Vector2(.88f,.865f);
        var animation = layer.gameObject.AddComponent<VoiceIllustration>();
        float[] sizes = { 104, 154, 83, 179, 126, 88, 144 };
        for (int i=0;i<sizes.Length;i++)
        {
            float phase = i*2.4f;
            var rt = Orb(layer,sizes[i],(i+1)/8f,.89f+.1f*Mathf.Cos(phase)).rectTransform;
            rt.anchorMin = rt.anchorMax = new Vector2(.073f+.142f*i, .5f+.105f*Mathf.Sin(phase));
            float speed = .42f+.105f*i;
            animation.draw += t =>
            {
                float a = t*speed + phase;
                rt.anchoredPosition = new Vector2(23*Mathf.Sin(a)+8*Mathf.Sin(1.53f*a),
                    14*Mathf.Cos(.83f*a)+6*Mathf.Sin(1.24f*a));
            };
        }
    }

    internal static void ConfigureGuide(Transform parent, TMP_Text text)
    {
        if (parent.Find("Speaker circle")) return;
        text.rectTransform.anchorMin = new Vector2(.03f,.15f);
        text.rectTransform.anchorMax = new Vector2(.59f,.86f);
        text.rectTransform.offsetMin = text.rectTransform.offsetMax = Vector2.zero;
        text.enableAutoSizing = true;
        text.textWrappingMode = TextWrappingModes.NoWrap;
        text.fontSizeMin = 32;
        text.fontSizeMax = 62;
        text.alignment = TextAlignmentOptions.Center;
        text.color = Ink;
        var start = (RectTransform)parent.Find("NextButton");
        start.anchorMin = start.anchorMax = new Vector2(.78f,.19f);
        start.anchoredPosition = Vector2.zero;
        start.localScale = Vector3.one*.78f;
        var stage = Rect(parent,"Speaker circle",.78f,.65f,0,0);
        Ring(stage,630).rectTransform.sizeDelta = new Vector2(630,568);
        for (int i=0;i<8;i++)
        {
            float angle = (i+.5f)*Mathf.PI/4;
            var box = Shape(stage,"Speaker",56,84,M1Presentation.RoundedButtonSprite(),Ink);
            box.type = Image.Type.Sliced;
            box.pixelsPerUnitMultiplier = 3;
            box.rectTransform.anchoredPosition = new Vector2(312*Mathf.Cos(angle),282*Mathf.Sin(angle));
            Circle(box.transform,14,Color.white).rectTransform.anchoredPosition = Vector2.up*21;
            Circle(box.transform,32,M1Palette.Middle).rectTransform.anchoredPosition = Vector2.down*12;
            Circle(box.transform,16,Ink).rectTransform.anchoredPosition = Vector2.down*12;
        }
        Circle(stage,66,Ink).rectTransform.anchoredPosition = Vector2.up*114;
        Limb(stage,new Vector2(0,46),new Vector2(0,-38),68);
        var animation = stage.gameObject.AddComponent<VoiceIllustration>();
        for(int side=-1;side<=1;side+=2)
        {
            int sign = side;
            Limb(stage,new Vector2(sign*15,-35),new Vector2(sign*30,-150),33);
            Vector2 shoulder = new Vector2(sign*24,50);
            var upper = Limb(stage,shoulder,shoulder,26);
            var lower = Limb(stage,shoulder,shoulder,23);
            var hand = Circle(stage,30,Ink).rectTransform;
            var voice = Orb(stage,60,side>0?.2f:.8f).rectTransform;
            var echo = Orb(stage,32,.4f,.7f);
            animation.draw += t =>
            {
                float a = t+sign*.85f;
                Vector2 elbow = shoulder + new Vector2(sign*83*Mathf.Cos(.8f*Mathf.Sin(a)),63*Mathf.Sin(a)-14);
                Vector2 tip = elbow + new Vector2(sign*(57+15*Mathf.Cos(2*a)),78*Mathf.Sin(a+.52f));
                Pose(upper,shoulder,elbow);
                Pose(lower,elbow,tip);
                hand.anchoredPosition = tip;
                voice.anchoredPosition = tip + new Vector2(sign*(53+7*Mathf.Sin(2*a)),20*Mathf.Cos(2*a));
                echo.rectTransform.anchoredPosition = new Vector2(sign*(168+31*Mathf.Cos(a)),-100+44*Mathf.Sin(2*a));
            };
        }
    }

    private static RectTransform Limb(Transform stage,Vector2 from,Vector2 to,float width)
    {
        var image = Shape(stage,"Silhouette",width,width,M1Presentation.RoundedButtonSprite(),Ink);
        image.type = Image.Type.Sliced;
        image.pixelsPerUnitMultiplier = 48/width;
        Pose(image.rectTransform,from,to);
        return image.rectTransform;
    }

    private static void Pose(RectTransform limb,Vector2 from,Vector2 to)
    {
        Vector2 delta = to-from;
        limb.anchoredPosition = (from+to)*.5f;
        limb.sizeDelta = new Vector2(limb.sizeDelta.x,delta.magnitude+limb.sizeDelta.x);
        limb.localRotation = Quaternion.Euler(0,0,Mathf.Atan2(-delta.x,delta.y)*Mathf.Rad2Deg);
    }
}
