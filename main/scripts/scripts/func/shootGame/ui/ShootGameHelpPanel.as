package func.shootGame.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import func.shootGame.ShootGameControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.StringUtil;
   
   public class ShootGameHelpPanel extends CommonWindow
   {
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_viewPreview:ShootGamePrieview;
      
      private var m_txtRate:F_itemTip;
      
      public function ShootGameHelpPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = -220;
         m_mainView.x = -150;
         m_rewardVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_rewardVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_rewardVec[0].addOrUpdateIconByPropId(30274);
         m_rewardVec[1].addOrUpdateIconByPropId(30275);
         m_rewardVec[2].addOrUpdateIconByPropId(30276);
         m_rewardVec[3].addOrUpdateIconByPropId(30277);
         m_txtRate = new F_itemTip(m_mainView["fla_txtRate"]);
         m_txtRate.tipWidth = 200;
         m_viewPreview = new ShootGamePrieview(m_mainView["fla_mcPreSkin"] as MovieClip);
         this.previewSoulWater(11,1015);
         this.resetDate();
      }
      
      public function previewSoulWater(param1:int, param2:int) : void
      {
         m_viewPreview.previewSoulWater(param1,param2);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ShootGame";
         mainViewClass = "ShootGame_Help_Panel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      private function resetDate() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc7_:Array = null;
         var _loc8_:Number = NaN;
         var _loc3_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc1_:Array = ShootGameControl.getInstance().rateData;
         var _loc6_:String = "";
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc4_];
            if(_loc2_)
            {
               _loc7_ = StringUtil.extractStringToArrayInArray(_loc2_["RewardList"]);
               _loc8_ = Number(_loc2_["Ratio"]);
               _loc3_ = int(_loc2_["Type"]);
               if(_loc3_ == 2)
               {
                  _loc5_ = GameData.g_propList.getProp(_loc7_[0][0]);
                  _loc6_ = _loc6_ + "\n<font color=\'#FFFF00\'>※</font>" + _loc5_.name + "（<font color=\'#00FF00\'>" + _loc8_ / 10 + "%</font>）";
               }
            }
            _loc4_++;
         }
         m_txtRate.tipContent = "<font color=\'#00FF00\'>奖品概率:（蹴鞠门票（金）)</font>" + _loc6_;
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_viewPreview.update();
      }
   }
}

