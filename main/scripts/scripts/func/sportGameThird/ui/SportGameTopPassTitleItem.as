package func.sportGameThird.ui
{
   import cfg.Global;
   import data.PlayerData;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import func.passTitle.data.PassTitleData;
   import func.sportGameThird.data.SportGamePassTittleConfigData;
   import func.sportGameThird.data.SportGamePassTittleConfigDataItem;
   import render.role.PlayerFashion;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   
   public class SportGameTopPassTitleItem extends F_displayPlugin
   {
      
      private var m_mcMain:MovieClip;
      
      private var m_bitmapTitle:Bitmap;
      
      private var m_txtName:F_label;
      
      private var m_mcFashion:MovieClip;
      
      private var m_kFashion:PlayerFashion;
      
      private var m_mcBG:MovieClip;
      
      private var m_mcTitle:MovieClip;
      
      private var m_mcScore:MovieClip;
      
      private var m_txtScore:F_label;
      
      public function SportGameTopPassTitleItem(param1:MovieClip)
      {
         super(param1);
         m_mcMain = param1;
         InitUI();
      }
      
      private function InitUI() : void
      {
         m_mcFashion = m_mcMain["fla_mcFashion"];
         m_kFashion = new PlayerFashion();
         m_mcFashion.addChild(m_kFashion);
         m_mcBG = m_mcMain["fla_mcBG"];
         m_mcBG.stop();
         m_mcBG.visible = false;
         m_mcScore = m_mcMain["fla_mcScore"];
         m_mcScore.visible = false;
         m_txtScore = new F_label(m_mcScore["fla_txtScore"]);
         m_txtScore.text = "0";
         m_txtName = new F_label(m_mcScore["fla_txtName"]);
         m_txtName.text = "虚位以待";
      }
      
      public function setPlayer(param1:PlayerData, param2:Boolean = false) : void
      {
         var _loc4_:String = null;
         if(!param1)
         {
            m_mcMain.visible = false;
            return;
         }
         m_mcMain.visible = true;
         m_kFashion.reset(param1);
         m_kFashion.renderBackground(param2);
         m_txtName.text = param1.name.toString();
         m_txtName.visible = true;
         if(this.m_mcTitle && this.m_mcTitle.parent)
         {
            this.m_mcTitle.parent.removeChild(this.m_mcTitle);
            this.m_mcTitle = null;
         }
         var _loc3_:int = int(PassTitleData.getTitleResId(param1.curPassTitle));
         if(_loc3_ == 28 || _loc3_ == 29 || _loc3_ == 30 || _loc3_ == 31)
         {
            if(this.m_bitmapTitle && this.m_bitmapTitle.parent)
            {
               this.m_bitmapTitle.parent.removeChild(this.m_bitmapTitle);
               this.m_bitmapTitle = null;
            }
            m_mcTitle = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_" + _loc3_) as MovieClip;
            m_mcTitle.x = -(m_mcTitle.width / 2);
            m_mcTitle.y = -195 - m_mcTitle.height;
            m_mcFashion.addChild(m_mcTitle);
         }
         else
         {
            _loc4_ = getPassTitleIndex(param1);
            if(!m_bitmapTitle)
            {
               m_bitmapTitle = new Bitmap();
               m_mcFashion.addChild(m_bitmapTitle);
            }
            m_bitmapTitle.bitmapData = Global.g_ResourcesManager.getResForBitmap("Fla_Interface1_PassTitle_" + _loc4_);
            m_bitmapTitle.x = -(m_bitmapTitle.width / 2);
            m_bitmapTitle.y = -225 - m_bitmapTitle.height;
         }
         if(param1.country > 0 && param1.country < 5)
         {
            m_mcBG.visible = true;
            m_mcBG.gotoAndStop(param1.country);
         }
         else
         {
            m_mcBG.visible = false;
         }
         m_mcScore.visible = true;
         m_txtScore.text = param1.sportTotalScore;
      }
      
      private function getPassTitleIndex(param1:PlayerData) : String
      {
         var _loc2_:String = null;
         var _loc3_:SportGamePassTittleConfigDataItem = SportGamePassTittleConfigData.getInstance().GetPassTittle(param1.curPassTitle);
         if(_loc3_)
         {
            switch(_loc3_.TittleType - 2)
            {
               case 0:
                  _loc2_ = param1.country + "_" + PassTitleData.getTitleResId(param1.curPassTitle);
                  break;
               case 1:
                  _loc2_ = PassTitleData.getTitleResId(param1.curPassTitle);
                  break;
               default:
                  _loc2_ = param1.country + "_0";
            }
            return _loc2_;
         }
         return param1.country + "_0";
      }
   }
}

