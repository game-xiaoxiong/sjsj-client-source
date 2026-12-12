package func.skinReserveActivity
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import debuge.SoulSkillAnimationController;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class SkinReservePanel extends CommonWindow
   {
      
      private var SOUL_ID:int = 10029;
      
      private var GIFT:int = 18263;
      
      private var SOUL_SKIN:int = 100;
      
      private var m_mcProgressBar:MovieClip;
      
      private var m_btnReserve:F_button;
      
      private var m_btnTip:F_button;
      
      private var m_textBookNum:F_label;
      
      private var m_gridRewad:F_absGrid;
      
      private var m_vecItem:Vector.<SkinItem>;
      
      private var m_mcTip:F_itemTip;
      
      private var m_btnBuy1:F_button;
      
      private var m_btnBuy2:F_button;
      
      private var m_mcContainer:MovieClip;
      
      private var m_mc1:MovieClip;
      
      private var m_mcTage:MovieClip;
      
      private var m_mcTage1:MovieClip;
      
      private var m_guideSoulSkillAnimation:GuideSoulSkillAnimation;
      
      private var m_numArr:Array = [];
      
      private var m_name:String;
      
      private var m_index:int;
      
      public function SkinReservePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = -25;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(22);
         m_btnReserve = new F_button(m_mainView["fla_btnReserve"] as SimpleButton);
         m_btnBuy1 = new F_button(m_mainView["fla_btnBuy1"] as SimpleButton);
         m_btnBuy1.visible = false;
         m_btnBuy2 = new F_button(m_mainView["fla_btnBuy2"] as SimpleButton);
         m_btnBuy2.visible = false;
         m_mc1 = m_mainView["fla_mc1"] as MovieClip;
         m_mc1.visible = true;
         m_btnTip = new F_button(m_mainView["fla_mcTip"] as SimpleButton);
         m_mcTip = new F_itemTip(m_mainView["fla_mcTip"]);
         m_gridRewad = new F_absGrid(1,m_mainView["fla_mcReward"]);
         m_gridRewad.addOrUpdateIconByPropId(_loc1_["Param1"]);
         m_textBookNum = new F_label(m_mainView["fla_mc1"]["fla_mcBookNum"] as TextField);
         m_mcProgressBar = m_mainView["fla_mcProgressBar"] as MovieClip;
         m_mcProgressBar.gotoAndStop(1);
         m_mcTage = m_mainView["fla_mcTage"] as MovieClip;
         m_mcTage1 = m_mainView["fla_mcTage1"] as MovieClip;
         m_mcTage1.visible = false;
         m_mcTage.visible = false;
         m_vecItem = new Vector.<SkinItem>();
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            m_vecItem.push(new SkinItem(m_mainView["fla_mcskinItem" + _loc2_],_loc2_ + 1));
            m_vecItem[0].hide();
            _loc2_++;
         }
         m_mcTip.tipContent = "规则说明：\n【预定阶段】：\n<font color=\'#33FF00\'>8月4日-8月10日</font>\n1、消耗10元宝即可完成预定，预定成功将会赠送一个价值20元宝的礼包（彩星魂碎片包（小）*1、中型铜币卡*1）；\n2、全服的预定总人数若达到指定数量，购买皮肤时，已预定的玩家将会获得对应折扣；\n【购买阶段】：\n<font color=\'#33FF00\'>8月11日-8月31日</font>\n1、已预定的玩家可按照“对应折扣后的元宝数减去预订花费元宝数”进行购买；\n2、未提前预定的玩家只能用原价购买皮肤。\n";
         var _loc4_:MovieClip = m_mainView["fla_preContainer"];
         m_mcContainer = _loc4_["fla_mcContainer"];
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            m_numArr.push(int(SkinReserveControl.getInstance.getTaskXMLStr(_loc3_ + 1,"OrderNumber")));
            _loc3_++;
         }
         resetSkillAnimation();
         var _loc5_:PropBaseData = GameData.g_propList.getProp(SOUL_ID);
         m_name = StringUtil.remove(_loc5_.name,"武魂");
         update();
      }
      
      private function resetSkillAnimation() : void
      {
         m_guideSoulSkillAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(SOUL_ID,10410201,0,0,0,SOUL_SKIN);
         m_guideSoulSkillAnimation.resetPlayerData();
         m_mcContainer.addChild(m_guideSoulSkillAnimation);
         m_guideSoulSkillAnimation.onStand();
      }
      
      private function onReserve(param1:MouseEvent) : void
      {
         var _loc3_:String = "确定使用10元宝预定" + m_name + "皮肤吗？将获得价值20元宝的预定礼包！";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
         _loc2_.yesLabel = "预定";
         _loc2_.noLabel = "取消";
         _loc2_.yesCallBack = onBook;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onBook() : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
            return;
         }
         SkinReserveSend.requestOrderDiscountBook();
      }
      
      private function onBuy1(param1:MouseEvent) : void
      {
         m_index = 1;
         onBuy();
      }
      
      private function onBuy2(param1:MouseEvent) : void
      {
         m_index = 2;
         onBuy();
      }
      
      private function onBuy() : void
      {
         var _loc6_:String = null;
         _loc6_ = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         _loc6_ = null;
         _loc6_ = null;
         var _loc2_:int = SkinReserveControl.getInstance.m_bookId;
         var _loc1_:int = int(SkinReserveControl.getInstance.getTaskXMLStr(_loc2_,"DiscountMoney"));
         var _loc5_:int = int(SkinReserveControl.getInstance.getTaskXMLStr(_loc2_,"Money1"));
         if(SkinReserveControl.getInstance.m_isBook == 1)
         {
            if(m_index == 1)
            {
               _loc6_ = "您已预定，确定使用<font color=\'#33FF00\'>" + (_loc1_ - 10) + "</font>元宝购买" + m_name + "皮肤吗？";
            }
            else
            {
               if(m_index != 2)
               {
                  return;
               }
               _loc6_ = "您已预定，确定使用<font color=\'#33FF00\'>" + (_loc5_ - 10) + "</font>元宝购买" + m_name + "优+武魂和魔关风皮肤吗？";
            }
         }
         else
         {
            _loc7_ = int(SkinReserveControl.getInstance.getTaskXMLStr(_loc2_,"Money2"));
            _loc4_ = int(SkinReserveControl.getInstance.getTaskXMLStr(_loc2_,"Money3"));
            if(m_index == 1)
            {
               _loc6_ = "您未预定，确定使用原价<font color=\'#33FF00\'>" + _loc7_ + "</font>元宝购买" + m_name + "皮肤吗？";
            }
            else
            {
               if(m_index != 2)
               {
                  return;
               }
               _loc6_ = "您未预定，确定使用原价<font color=\'#33FF00\'>" + _loc4_ + "</font>元宝购买" + m_name + "优+武魂和魔关风皮肤吗？";
            }
         }
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc6_,"系统提示",4);
         _loc3_.yesLabel = "购买";
         _loc3_.noLabel = "取消";
         _loc3_.yesCallBack = onBought;
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function onBought() : void
      {
         SkinReserveSend.requestOrderDiscountBuy(m_index);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SkinReservePanel";
         mainViewClass = "SJ_SkinReservePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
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
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(m_mainView == null)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            m_vecItem[_loc3_].update(_loc3_ + 1);
            _loc3_++;
         }
         var _loc1_:Number = SkinReserveControl.getInstance.m_bookNum;
         m_textBookNum.htmlText = "2150+";
         var _loc4_:int = 10;
         if(_loc1_ < m_numArr[1])
         {
            _loc2_ = Math.ceil(_loc1_ / m_numArr[1] * 20);
            _loc4_ = 10;
         }
         else if(_loc1_ < m_numArr[2])
         {
            _loc2_ = Math.ceil((_loc1_ - m_numArr[1]) / (m_numArr[2] - m_numArr[1]) * 20 + 20);
            _loc4_ = 9;
         }
         else if(_loc1_ < m_numArr[3])
         {
            _loc2_ = Math.ceil((_loc1_ - m_numArr[2]) / (m_numArr[3] - m_numArr[2]) * 20 + 40);
            _loc4_ = 8;
         }
         else if(_loc1_ < m_numArr[4])
         {
            _loc2_ = Math.ceil((_loc1_ - m_numArr[3]) / (m_numArr[4] - m_numArr[3]) * 20 + 60);
            _loc4_ = 7;
         }
         else if(_loc1_ < m_numArr[5])
         {
            _loc2_ = Math.ceil((_loc1_ - m_numArr[4]) / (m_numArr[5] - m_numArr[4]) * 20 + 80);
            _loc4_ = 6;
         }
         else
         {
            _loc2_ = 100;
            _loc4_ = 5;
         }
         this.m_mcProgressBar.gotoAndStop(_loc2_);
         if(SkinReserveControl.getInstance.m_curStage == 1)
         {
            m_btnReserve.visible = true;
            m_btnReserve.addEventListener("click",onReserve);
            m_btnBuy1.visible = false;
            m_mc1.visible = true;
            if(SkinReserveControl.getInstance.m_isBook == 0)
            {
               m_btnReserve.enabled = true;
            }
            else
            {
               m_btnReserve.visible = false;
               m_mcTage.visible = true;
            }
         }
         else if(SkinReserveControl.getInstance.m_curStage == 2)
         {
            m_btnReserve.visible = false;
            m_gridRewad.visible = false;
            m_btnBuy1.visible = true;
            m_mcTage.visible = false;
            m_btnBuy1.addEventListener("click",onBuy1);
            if(SkinReserveControl.getInstance.m_isBought == 0)
            {
               m_btnBuy1.enabled = true;
            }
            else
            {
               m_btnBuy1.visible = false;
               m_mcTage1.visible = true;
            }
         }
      }
   }
}

