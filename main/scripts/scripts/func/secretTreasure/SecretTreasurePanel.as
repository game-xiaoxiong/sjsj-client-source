package func.secretTreasure
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.rewardBubble.RewardBubbleControl;
   import func.yuandan2015.Yuandan2015ConfigData;
   import func.yuandan2015.Yuandan2015Data;
   import func.yuandan2015.Yuandan2015Send;
   import ui.commonComponent.CommonMouseZoom;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class SecretTreasurePanel extends CommonWindow
   {
      
      private var m_txtCharged:F_label;
      
      private var m_txtNormalEd:F_label;
      
      private var m_txtGreatEd:F_label;
      
      private var m_txtConsume:F_label;
      
      private var m_txtNormalStone:F_label;
      
      private var m_txtGreatStone:F_label;
      
      private var m_txtPage:F_label;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_btnCrackEgg:SimpleButton;
      
      private var m_btnGreatCrackEgg:SimpleButton;
      
      private var m_btnNormalCrackEgg:SimpleButton;
      
      private var m_mcChuizi:MovieClip;
      
      private var m_mcEggVec:Vector.<CommonMouseZoom>;
      
      private var m_exchangeItemVec:Vector.<SecretTreasureItem>;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var page:int = 5;
      
      private var m_txtgridVec:Vector.<TextField>;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_animation1:MovieClip;
      
      private var m_animation2:MovieClip;
      
      private var m_waziState:Boolean;
      
      private var m_mcSnowBall:MovieClip;
      
      private var m_btnIceVec:Vector.<SimpleButton>;
      
      private var m_funcData:Yuandan2015Data;
      
      private var m_curEgg:MovieClip;
      
      public function SecretTreasurePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(9);
         Yuandan2015Data.REWARD_ITEM = StringUtil.extractStringToNumberArray(_loc1_["Param1"]);
         m_txtCharged = new F_label(m_mainView["fla_txtChargedEd"]);
         m_txtNormalEd = new F_label(m_mainView["fla_txtNormalEd"]);
         m_txtGreatEd = new F_label(m_mainView["fla_txtGreatEd"]);
         m_txtConsume = new F_label(m_mainView["fla_txtConsumeEd"]);
         m_mcChuizi = Global.g_ResourcesManager.getResForDisObj("Treasure_Chuizi_mc") as MovieClip;
         m_exchangeItemVec = new Vector.<SecretTreasureItem>();
         m_mcEggVec = new Vector.<CommonMouseZoom>();
         m_gridVec = new Vector.<F_absGrid>();
         m_txtgridVec = new Vector.<TextField>();
         m_btnIceVec = new Vector.<SimpleButton>();
         _loc2_ = 1;
         while(_loc2_ <= page)
         {
            if(_loc2_ < 3)
            {
               m_mcEggVec.push(new CommonMouseZoom(m_mainView["fla_mcEgg" + _loc2_],m_mcChuizi,false));
               m_mcEggVec[_loc2_ - 1].content.addEventListener("click",onMouseCrack);
               (m_mcEggVec[_loc2_ - 1].content as MovieClip).gotoAndStop(1);
               m_mcEggVec[_loc2_ - 1].content.visible = false;
               m_mcEggVec[_loc2_ - 1].content.addEventListener("mouseUp",onMouseUp);
               m_mcEggVec[_loc2_ - 1].content.addEventListener("mouseDown",onMouseDown);
            }
            if(_loc2_ < 4)
            {
               m_gridVec.push(new F_absGrid(0,m_mainView["fla_mcKeng" + _loc2_]));
               m_txtgridVec.push(m_mainView["fla_txtKeng" + _loc2_]);
            }
            m_exchangeItemVec.push(new SecretTreasureItem(m_mainView["fla_mc" + _loc2_]));
            _loc2_++;
         }
         m_txtNormalStone = new F_label(m_mainView["fla_txtNormalStone"]);
         m_txtGreatStone = new F_label(m_mainView["fla_txtGreatStone"]);
         m_btnCrackEgg = m_mainView["fla_btnCrack10"];
         m_btnCrackEgg.addEventListener("click",onMouseCrack10);
         m_btnCharge = m_mainView["fla_btnCharge"];
         m_btnCharge.addEventListener("click",onMouseCharge);
         m_btnPageUp = m_mainView["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_btnNextPage"] as SimpleButton;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_curPage = 1;
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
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
      
      private function onMouseCharge(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      private function onMouseCrack(param1:MouseEvent) : void
      {
         if(m_funcData.getEggByType(3) > 0)
         {
            Yuandan2015Send.request_eggs_crack(1);
         }
         else if(m_funcData.getEggByType(2) > 0)
         {
            Yuandan2015Send.request_eggs_crack(1);
         }
      }
      
      protected function onMouseGreatCrack10(param1:MouseEvent) : void
      {
         if(m_funcData.getEggByType(3) > 0)
         {
            Yuandan2015Send.request_eggs_crack(10,3);
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("数量不足");
         }
      }
      
      protected function onMouseNormalCrack10(param1:MouseEvent) : void
      {
         if(m_funcData.getEggByType(2) > 0)
         {
            Yuandan2015Send.request_eggs_crack(10,2);
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("数量不足");
         }
      }
      
      protected function onMouseCrack10(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var onRequest:* = function():void
         {
            m_curEgg.gotoAndStop(1);
            Yuandan2015Send.request_eggs_crack(10);
         };
         if(m_funcData.checkCanCrack(10))
         {
            m_waziState = m_funcData.getEggByType(3) > 0;
            m_curEgg.addFrameScript(m_curEgg.totalFrames - 1,onRequest);
            m_curEgg.gotoAndPlay(1);
            return;
         }
         PromptControl.getInstance().autoDestroyTextAtMousePosition("数量不足");
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_funcData = SecretTreasureControl.getInstance().funcData;
         m_txtCharged.text = m_funcData.charged.toString();
         m_txtGreatEd.text = m_funcData.greatEd.toString();
         m_txtNormalEd.text = m_funcData.normalEd.toString();
         m_txtConsume.text = m_funcData.consume.toString();
         m_txtNormalStone.text = m_funcData.getEggByType(2).toString();
         m_txtGreatStone.text = m_funcData.getEggByType(3).toString();
         if(m_funcData.getEggByType(3))
         {
            m_mcChuizi.gotoAndStop(1);
         }
         else
         {
            m_mcChuizi.gotoAndStop(3);
         }
         m_maxPage = (Yuandan2015ConfigData.getInstance().getDicLength() + page - 1) / page;
         if(m_curPage == 1)
         {
            m_btnPageUp.visible = false;
         }
         else
         {
            m_btnPageUp.visible = true;
         }
         if(m_curPage == m_maxPage)
         {
            m_btnPageDown.visible = false;
         }
         else
         {
            m_btnPageDown.visible = true;
         }
         _loc2_ = 0;
         while(_loc2_ < m_mcEggVec.length)
         {
            m_mcEggVec[_loc2_].content.visible = false;
            _loc2_++;
         }
         m_mcEggVec[0].content.visible = true;
         if(m_funcData.getEggByType(3) > 0)
         {
            m_mcEggVec[1].content.visible = true;
            m_mcEggVec[0].content.visible = false;
            m_curEgg = m_mcEggVec[1].content as MovieClip;
         }
         else
         {
            m_mcEggVec[0].content.visible = true;
            m_mcEggVec[1].content.visible = false;
            m_curEgg = m_mcEggVec[0].content as MovieClip;
         }
         _loc1_ = 0;
         while(_loc1_ < m_exchangeItemVec.length)
         {
            m_exchangeItemVec[_loc1_].update((m_curPage - 1) * page + _loc1_ + 1);
            if(_loc1_ < 3)
            {
               if(SecretTreasureControl.getInstance().funcData.coinArr[_loc1_ + 1])
               {
                  m_txtgridVec[_loc1_].text = SecretTreasureControl.getInstance().funcData.coinArr[_loc1_ + 1];
               }
               else
               {
                  m_txtgridVec[_loc1_].text = "0";
               }
               m_gridVec[_loc1_].addOrUpdateIconByPropId(Yuandan2015Data.REWARD_ITEM[_loc1_]);
            }
            _loc1_++;
         }
      }
      
      public function receiveCrackRet(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         PromptControl.getInstance().autoDestroyText("成功");
         _loc4_ = 1;
         while(_loc4_ < param1.length)
         {
            if(param1[_loc4_] > 0)
            {
               _loc2_ = int(Yuandan2015Data.REWARD_ITEM[_loc4_ - 1]);
               _loc3_ = int(param1[_loc4_]);
               _loc5_ = 0;
               while(_loc5_ < _loc3_)
               {
                  RewardBubbleControl.getInstance().addBubble(_loc2_,1,m_curEgg.localToGlobal(new Point(50,150)),1,m_curEgg.localToGlobal(new Point(250,250)));
                  _loc5_++;
               }
            }
            _loc4_++;
         }
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SecretExcavationTreasure";
         mainViewClass = "SecretExcavationTreasurePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         SecretTreasureControl.getInstance().isOpen = true;
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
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
      
      public function AnimationStart() : void
      {
         if(m_waziState)
         {
            m_animation2.visible = true;
            m_animation2.addEventListener("enterFrame",onEnterFrame1);
            m_animation2.gotoAndPlay(1);
         }
         else
         {
            m_animation1.visible = true;
            m_animation1.addEventListener("enterFrame",onEnterFrame);
            m_animation1.gotoAndPlay(1);
         }
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame < _loc2_.totalFrames)
         {
            m_mcEggVec[0].content.visible = false;
            m_mcEggVec[1].content.visible = false;
         }
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.gotoAndStop(_loc2_.totalFrames);
            _loc2_.removeEventListener("enterFrame",onEnterFrame);
         }
      }
      
      protected function onEnterFrame1(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame < _loc2_.totalFrames)
         {
            m_mcEggVec[0].content.visible = false;
            m_mcEggVec[1].content.visible = false;
         }
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.gotoAndStop(_loc2_.totalFrames);
            _loc2_.removeEventListener("enterFrame",onEnterFrame);
         }
      }
   }
}

