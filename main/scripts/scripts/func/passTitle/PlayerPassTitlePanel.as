package func.passTitle
{
   import cfg.Global;
   import data.GameData;
   import data.PlayerData;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import func.passTitle.data.PassTitleData;
   import render.role.PlayerFashion;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   
   public class PlayerPassTitlePanel extends F_displayPlugin
   {
      
      private var m_mcMain:MovieClip;
      
      private var m_bitmapTitle:Bitmap;
      
      private var m_txtName:F_label;
      
      private var m_mcFashion:MovieClip;
      
      private var m_kFashion:PlayerFashion;
      
      private var m_mcBG:MovieClip;
      
      private var m_mcTitle:MovieClip;
      
      private var m_mcTitle1:MovieClip;
      
      private var m_bitmapTitle1:Bitmap;
      
      private var num:int = 0;
      
      private var m_mcWuShuang:MovieClip;
      
      public function PlayerPassTitlePanel(param1:MovieClip)
      {
         super(param1);
         m_mcMain = param1;
         InitUI();
      }
      
      private function InitUI() : void
      {
         m_mcFashion = m_mcMain["fla_mcPlayer"];
         m_kFashion = new PlayerFashion();
         m_mcFashion.addChild(m_kFashion);
         m_mcBG = m_mcMain["fla_mcBG"];
         m_mcBG.stop();
         m_mcBG.visible = false;
         m_txtName = new F_label(m_mcMain["fla_txtName"]);
         m_txtName.visible = false;
         m_bitmapTitle = new Bitmap();
         m_bitmapTitle1 = new Bitmap();
         m_mcWuShuang = m_mcMain["fla_mcWuShuang"];
         m_mcWuShuang.visible = false;
         m_mcWuShuang.gotoAndStop(1);
      }
      
      public function setPlayer(param1:PlayerData) : void
      {
         m_kFashion.reset(param1);
         m_kFashion.renderBackground(false);
         m_txtName.text = param1.name;
         if(param1.country > 0 && param1.country < 5)
         {
            m_mcBG.visible = true;
            m_mcBG.gotoAndStop(param1.country);
         }
         else
         {
            m_mcBG.visible = true;
            m_mcBG.gotoAndStop(5);
         }
         var _loc3_:int = int(GameData.me.soulID);
         var _loc2_:Boolean = PassTitleControl.getInstance().ifHaveWuShuangTitleBySoulId(_loc3_);
         this.m_mcWuShuang.visible = false;
      }
      
      private function drawPassTitle(param1:PlayerData) : void
      {
         var _loc2_:String = null;
         var _loc3_:PassTitleData = PassTitleData.getTitleDataById(param1.curPassTitle);
         if(_loc3_)
         {
            if(_loc3_.showType == 2)
            {
               m_mcTitle = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_" + _loc3_.resId) as MovieClip;
               m_mcTitle.x = -m_mcBG.width / 2 - (m_mcTitle.width - m_mcBG.width) / 2;
               m_mcTitle.y = -260 - m_mcTitle.height / 2;
               m_mcFashion.addChild(m_mcTitle);
            }
            else
            {
               _loc2_ = getPassTitleIndex(param1);
               m_bitmapTitle.bitmapData = Global.g_ResourcesManager.getResForBitmap("Fla_Interface1_PassTitle_" + _loc2_);
               m_bitmapTitle.x = -m_mcBG.width / 2 - (m_bitmapTitle.width - m_mcBG.width) / 2;
               m_bitmapTitle.y = -260 - m_bitmapTitle.height / 2;
               m_mcFashion.addChild(m_bitmapTitle);
            }
         }
      }
      
      private function drawPassTitle1(param1:PlayerData) : void
      {
         var _loc2_:String = null;
         var _loc3_:PassTitleData = PassTitleData.getTitleDataById(param1.wheelSportTitle);
         if(_loc3_)
         {
            if(_loc3_.showType == 2)
            {
               m_mcTitle1 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_" + _loc3_.resId) as MovieClip;
               m_mcTitle1.x = -m_mcBG.width / 2 - (m_mcTitle1.width - m_mcBG.width) / 2;
               m_mcTitle1.y = -260 - m_mcTitle1.height / 2 - num * 40;
               m_mcFashion.addChild(m_mcTitle1);
            }
            else
            {
               _loc2_ = getPassTitleIndex(param1);
               m_bitmapTitle1.bitmapData = Global.g_ResourcesManager.getResForBitmap("Fla_Interface1_PassTitle_" + _loc3_.resId);
               m_bitmapTitle1.x = -m_mcBG.width / 2 - (m_bitmapTitle1.width - m_mcBG.width) / 2;
               m_bitmapTitle1.y = -260 - m_bitmapTitle1.height / 2 - num * 40;
               m_mcFashion.addChild(m_bitmapTitle1);
            }
         }
      }
      
      private function getPassTitleIndex(param1:PlayerData) : String
      {
         var _loc2_:String = null;
         var _loc3_:int = int(PassTitleData.getTitleResId(param1.curPassTitle));
         var _loc4_:PassTitleData = PassTitleData.getTitleDataById(param1.curPassTitle);
         if(param1.curPassTitle != 0 && _loc4_)
         {
            if(_loc3_ == 17 || _loc3_ == 18 || _loc3_ == 19 || _loc3_ == 20)
            {
               _loc2_ = _loc3_.toString();
            }
            else if(_loc4_.nation > 0)
            {
               _loc2_ = param1.country + "_" + _loc4_.resId;
            }
            else
            {
               _loc2_ = _loc4_.resId;
            }
         }
         else
         {
            _loc2_ = param1.country + "_0";
         }
         return _loc2_;
      }
      
      public function setWuShuangBgState(param1:Boolean) : void
      {
      }
   }
}

