package newFunc.deityWeaponLottery
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class DeityWeaponLotteryExchPanel extends CommonWindow
   {
      
      private var page:int = 9;
      
      private var exchList:Array;
      
      private var exchBtnList:Array;
      
      private var mcArr:Array;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_content:MovieClip;
      
      private var m_txtAllNum:TextField;
      
      private var m_alert:Boolean = false;
      
      public function DeityWeaponLotteryExchPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc8_:F_absGrid = null;
         var _loc2_:TextField = null;
         var _loc6_:F_label = null;
         var _loc7_:MovieClip = null;
         var _loc4_:TextField = null;
         var _loc1_:F_button = null;
         super.abs_initChildrenName();
         exchList = [];
         exchBtnList = [];
         m_txtAllNum = m_mainView["fla_textExch"];
         _loc5_ = 0;
         while(_loc5_ < page)
         {
            _loc3_ = m_mainView["fla_mcExch" + _loc5_];
            _loc8_ = new F_absGrid(0,_loc3_["fla_grid"]);
            _loc2_ = _loc3_["fla_textName"];
            _loc6_ = new F_label(_loc3_["fla_txtCost"]);
            _loc7_ = _loc3_["fla_mcHad"];
            _loc4_ = _loc3_["fla_txtTimes"];
            exchList.push([_loc3_,_loc8_,_loc2_,_loc6_,_loc7_,_loc4_]);
            _loc1_ = new F_button(_loc3_["fla_btnExch"]);
            _loc1_.addEventListener("click",onExchang);
            exchBtnList.push(_loc1_);
            _loc5_++;
         }
         m_btnPageUp = m_mainView["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_btnNextPage"] as SimpleButton;
         m_textPage = new F_label(m_mainView["fla_textPageNum"] as TextField);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DeityWeaponLottery";
         mainViewClass = "DeityWeaponLotteryExchPanel";
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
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
         update();
         super.updateWhenShow();
      }
      
      private function onExchang(param1:MouseEvent) : void
      {
         var _cost:Array;
         var _prop:PropBaseData;
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var confirmRequestExchange:* = function():void
         {
            DeityWeaponLotterySend.requestDeityWeaponLotteryExch(_index + 1 + (m_curPage - 1) * page);
         };
         var _index:int = exchBtnList.indexOf(F_button(evt.currentTarget));
         var _data:Object = DeityWeaponLotteryControl.getInstance().getExchangeDataById(_index + 1 + (m_curPage - 1) * page);
         if(!m_alert)
         {
            if(_data)
            {
               _cost = StringUtil.extractStringToArray(_data["RewardList"]);
               _prop = GameData.g_propList.getProp(_cost[0]);
            }
            _msg = "确定用" + _data["Cnt2del"] + "个【祈愿星光】兑换" + _cost[1] + "个【" + _prop.name + "】吗？";
            _prompt = new PromptMsgCanCallBack(_msg,"系统提示",4,confirmRequestExchange);
            _prompt.checkLabel = "本次登录不再提示";
            _prompt.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            DeityWeaponLotterySend.requestDeityWeaponLotteryExch(_index + 1 + (m_curPage - 1) * page);
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Object = null;
         var _loc3_:Array = null;
         var _loc7_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_txtAllNum.text = DeityWeaponLotteryControl.getInstance().m_exchNum;
         _loc4_ = 0;
         while(_loc4_ < page)
         {
            _loc5_ = (m_curPage - 1) * page + _loc4_ + 1;
            _loc1_ = DeityWeaponLotteryControl.getInstance().getExchangeDataById(_loc5_);
            if(_loc1_)
            {
               exchList[_loc4_][0].visible = true;
               _loc3_ = StringUtil.extractStringToArray(_loc1_["RewardList"]);
               _loc7_ = GameData.g_propList.getProp(_loc3_[0]);
               _loc7_.curHeapNum = _loc3_[1];
               if(_loc3_[2] == 1)
               {
                  _loc7_.quality = 4;
               }
               exchList[_loc4_][1].addOrUpdateIcon(_loc7_);
               exchList[_loc4_][2].text = _loc7_.name;
               _loc6_ = int(_loc1_["Cnt2del"]);
               exchList[_loc4_][3].text = _loc6_;
               _loc8_ = DeityWeaponLotteryControl.getInstance().getExchangeTimes(_loc5_);
               _loc2_ = int(_loc1_["ExchMax"]);
               exchList[_loc4_][5].text = _loc8_ + "/" + _loc2_;
               if(DeityWeaponLotteryControl.getInstance().m_exchNum < _loc6_)
               {
                  exchBtnList[_loc4_].enabled = false;
               }
               else
               {
                  exchBtnList[_loc4_].enabled = true;
               }
               if(_loc8_ < _loc2_)
               {
                  exchList[_loc4_][4].visible = false;
               }
               else
               {
                  exchList[_loc4_][4].visible = true;
               }
            }
            else
            {
               exchList[_loc4_][0].visible = false;
            }
            _loc4_++;
         }
         if(DeityWeaponLotteryControl.getInstance().getExchangeDataLength())
         {
            m_maxPage = (DeityWeaponLotteryControl.getInstance().getExchangeDataLength() + page - 1) / page;
            if(m_curPage > m_maxPage)
            {
               m_curPage = m_maxPage;
            }
            m_textPage.text = m_curPage + "/" + m_maxPage;
         }
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_maxPage == 1)
         {
            m_btnPageUp.visible = false;
            m_btnPageDown.visible = false;
            m_textPage.visible = false;
         }
         else
         {
            m_btnPageUp.visible = true;
            m_btnPageDown.visible = true;
            m_textPage.visible = true;
         }
      }
   }
}

