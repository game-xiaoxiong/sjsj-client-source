package func.signGift
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class SignGiftPanel extends CommonWindow
   {
      
      private var m_btnGetVec:Vector.<SimpleButton>;
      
      private var m_mcHadVec:Vector.<MovieClip>;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_ItemVec:Vector.<SignGiftItem>;
      
      private var m_txtDay:TextField;
      
      private var m_tip:F_itemTip;
      
      public function SignGiftPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         super.abs_initChildrenName();
         m_btnGetVec = new Vector.<SimpleButton>();
         m_mcHadVec = new Vector.<MovieClip>();
         m_gridVec = new Vector.<F_absGrid>();
         _loc7_ = 0;
         while(_loc7_ < 4)
         {
            m_mcHadVec.push(m_mainView["fla_mcHad" + _loc7_]);
            m_mcHadVec[_loc7_].visible = false;
            m_btnGetVec.push(m_mainView["fla_btn" + _loc7_]);
            m_btnGetVec[_loc7_].filters = ColorTool.FILTER_GREY_COLOR;
            m_btnGetVec[_loc7_].addEventListener("click",onBtnClick);
            if(_loc7_ < 3)
            {
               m_gridVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc7_]));
            }
            _loc7_++;
         }
         var _loc3_:Object = SignGiftControl.getInstance().getDataById(3);
         var _loc2_:Object = SignGiftControl.getInstance().getDataById(5);
         var _loc1_:Object = SignGiftControl.getInstance().getDataById(7);
         var _loc5_:Array = StringUtil.extractStringToArrayInArray(_loc3_["AccumulateReward"]);
         var _loc4_:PropBaseData = GameData.g_propList.getProp(_loc5_[0][0]);
         _loc4_.curHeapNum = _loc5_[0][1];
         m_gridVec[0].addOrUpdateIcon(_loc4_);
         var _loc6_:Array = StringUtil.extractStringToArrayInArray(_loc2_["AccumulateReward"]);
         var _loc10_:PropBaseData = GameData.g_propList.getProp(_loc6_[0][0]);
         _loc10_.curHeapNum = _loc6_[0][1];
         m_gridVec[1].addOrUpdateIcon(_loc10_);
         var _loc8_:Array = StringUtil.extractStringToArrayInArray(_loc1_["AccumulateReward"]);
         var _loc11_:PropBaseData = GameData.g_propList.getProp(_loc8_[0][0]);
         _loc11_.curHeapNum = _loc8_[0][1];
         m_gridVec[2].addOrUpdateIcon(_loc11_);
         m_ItemVec = new Vector.<SignGiftItem>();
         _loc9_ = 0;
         while(_loc9_ < 14)
         {
            m_ItemVec.push(new SignGiftItem(m_mainView["fla_mcItem" + _loc9_],_loc9_ + 1));
            _loc9_++;
         }
         m_txtDay = m_mainView["fla_txtSignDay"];
         m_tip = new F_itemTip(m_mainView["fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每日登录游戏，即可直接领取当天的签到奖励。\n<font color=\'#00FF00\'>2.</font>若错过登录，可通过花费元宝进行补签。补签后，可领取该天奖励，且计入累计登录天数。\n<font color=\'#00FF00\'>3.</font>当累计登录天数达到指定天数时，还可领取额外的累计登录奖励。\n";
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnGetVec.indexOf(SimpleButton(param1.currentTarget)) + 1;
         if(_loc2_ == 1)
         {
            SignGiftSend.requestGetReward(1,3);
         }
         if(_loc2_ == 2)
         {
            SignGiftSend.requestGetReward(1,5);
         }
         if(_loc2_ == 3)
         {
            SignGiftSend.requestGetReward(1,7);
         }
         if(_loc2_ == 4)
         {
            SignGiftSend.requestGetReward(1,10);
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_txtDay.text = SignGiftControl.getInstance().m_signDay;
         _loc3_ = 0;
         while(_loc3_ < 14)
         {
            m_ItemVec[_loc3_].update();
            _loc3_++;
         }
         if(SignGiftControl.getInstance().m_signDay >= 3)
         {
            m_btnGetVec[0].filters = null;
         }
         if(SignGiftControl.getInstance().m_signDay >= 5)
         {
            m_btnGetVec[1].filters = null;
         }
         if(SignGiftControl.getInstance().m_signDay >= 7)
         {
            m_btnGetVec[2].filters = null;
         }
         if(SignGiftControl.getInstance().m_signDay >= 10)
         {
            m_btnGetVec[3].filters = null;
         }
         var _loc1_:Array = SignGiftControl.getInstance().m_totalList;
         if(_loc1_.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_loc1_[_loc2_] == 3)
               {
                  m_mcHadVec[0].visible = true;
               }
               if(_loc1_[_loc2_] == 5)
               {
                  m_mcHadVec[1].visible = true;
               }
               if(_loc1_[_loc2_] == 7)
               {
                  m_mcHadVec[2].visible = true;
               }
               if(_loc1_[_loc2_] == 10)
               {
                  m_mcHadVec[3].visible = true;
               }
               _loc2_++;
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SignGiftPanel";
         mainViewClass = "SJ_SignGift_Main";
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
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

