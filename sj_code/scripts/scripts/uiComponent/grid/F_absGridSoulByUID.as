package uiComponent.grid
{
   import cfg.constCFG;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   
   public class F_absGridSoulByUID extends F_displayPlugin
   {
      
      protected var m_strItemUID:String;
      
      protected var m_iGridSize:int;
      
      private var m_mcSoul:MovieClip;
      
      private var m_txtLevel:F_label;
      
      private var m_mcSelect:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_kSoulBitMap:ResetBitmap;
      
      private var m_curProp:PropBaseData;
      
      public function F_absGridSoulByUID(param1:MovieClip, param2:int = 1)
      {
         super(param1);
         this.m_mcSoul = param1;
         this.m_iGridSize = param2;
         this.InitUI();
         this.RegisterEvent();
      }
      
      public function get curProp() : PropBaseData
      {
         return this.m_curProp;
      }
      
      private function InitUI() : void
      {
         this.m_txtLevel = new F_label(this.m_mcSoul["fla_textLevel"]);
         this.m_mcSelect = this.m_mcSoul["fla_mcGridSelectEff"];
         this.m_mcAvatarHolder = this.m_mcSoul["fla_mcAvatarHolder"];
      }
      
      private function RegisterEvent() : void
      {
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      private function Update() : void
      {
         this.m_curProp = GameData.g_goodsList.getItem(this.m_strItemUID);
         this.clear();
         if(!this.m_curProp)
         {
            return;
         }
         var _loc1_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(this.m_curProp.avatarResId);
         var _loc2_:String = _loc1_.avatarName;
         switch(this.m_iGridSize)
         {
            case 2:
               _loc2_ += "_big";
               break;
            case 3:
               _loc2_ += "_long";
         }
         this.setAvatar(_loc2_);
         this.m_txtLevel.text = "Lv." + this.m_curProp.soulBallLv;
      }
      
      public function setItemID(param1:String) : void
      {
         if(this.m_strItemUID == param1)
         {
            return;
         }
         this.m_strItemUID = param1;
         this.Update();
      }
      
      protected function setAvatar(param1:String) : void
      {
         this.m_kSoulBitMap = new ResetBitmap();
         this.m_kSoulBitMap.getBitmapDataByStr(param1,constCFG.PROXY_RESOURCE_SOUL_SMALL_AVATAR);
         this.m_kSoulBitMap.x = 0;
         this.m_kSoulBitMap.y = 0;
         this.m_mcAvatarHolder.addChild(this.m_kSoulBitMap);
      }
      
      protected function clear() : void
      {
         if(Boolean(this.m_kSoulBitMap))
         {
            this.m_mcAvatarHolder.removeChild(this.m_kSoulBitMap);
            this.m_kSoulBitMap = null;
         }
         this.m_txtLevel.text = "";
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_mcSelect.visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_mcSelect.visible = false;
      }
   }
}

