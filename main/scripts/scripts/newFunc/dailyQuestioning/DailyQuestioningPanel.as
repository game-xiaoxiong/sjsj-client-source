package newFunc.dailyQuestioning
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class DailyQuestioningPanel extends CommonWindow
   {
      
      private var m_btnTage:MovieClip;
      
      private var m_btnSubmit:SimpleButton;
      
      private var m_txtQuestion:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_mcItem:Array;
      
      private var m_mcList:Array;
      
      private var Num:int = 3;
      
      private var m_tip:F_itemTip;
      
      private var select:int;
      
      private var m_id:int;
      
      private var m_answer:int;
      
      private var m_judge:int;
      
      public function DailyQuestioningPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:MovieClip = null;
         var _loc5_:F_label = null;
         var _loc1_:MovieClip = null;
         super.abs_initChildrenName();
         m_mainView.x = -120;
         m_txtQuestion = new F_label(m_mainView["fla_txtQuestion"]);
         m_txtQuestion.bold = true;
         m_txtDesc = new F_label(m_mainView["fla_txtDesc"]);
         m_btnSubmit = m_mainView["fla_btnSubmit"];
         m_btnSubmit.addEventListener("click",OnSubmit);
         m_btnTage = m_mainView["fla_mcTage"];
         m_btnTage.visible = false;
         m_mcItem = [];
         m_mcList = [];
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc2_ = m_mainView["fla_mcItem" + _loc4_];
            _loc3_ = m_mainView["fla_mcItem" + _loc4_]["fla_mcBg"];
            _loc3_.gotoAndStop(1);
            _loc5_ = new F_label(m_mainView["fla_mcItem" + _loc4_]["fla_txtAnswer"]);
            _loc1_ = m_mainView["fla_mcItem" + _loc4_]["fla_mc1"];
            _loc1_.visible = false;
            m_mcList.push(_loc2_);
            m_mcItem.push([_loc2_,_loc3_,_loc5_,_loc1_]);
            _loc4_++;
         }
         m_tip = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_tip.tipWidth = 400;
         m_tip.tipContent = "剧情梗概：蚩尤利用在战场上吸收的高洁魂灵，伪装自己入侵郭女王所在的极乐净土，试图触达神祇在冥界留下的遗物——时间。放逐者联盟的幽灵被斩杀殆尽，郭女王为护佑殊死一战间，在小武将让渡身上时间下，时间逆转，回到未死亡之前。郭女王也因自身表现获得净土高洁灵魂的认可，名为“灵魂之翼”的利剑展开，穹顶展开，天降的炽火灼烧罪恶。由于和神郭女王交换时间，小武将变成了死去的亡魂。双方大战之际，小武将被卷入漩涡。再度醒来是在一座城中，小武将失去记忆。城中一切颇为熟悉，然而处处透着诡谲。亡魂在此当家做主，他们拘捕了一批自裂隙中入侵的活人，将他们打入大牢，等待城主回来审问。城中做主的是董卓，在他外出后，是他身边的刀笔吏——名为祢衡的男子主政。小武将在城中游走时，与开道馆的主人郭淮不打不相识。失去记忆的郭淮为寻找丢失的誓师戒来到城中，二人一起调查，与亡灵们展开接触。随着调查深入，发现幽灵失去记忆与城主收走他们重要的回忆物品有关。众人突破游灵巡卫们，取回珍贵之物的叛逆之举，由此徐徐展开——";
         m_tip.visible = false;
         update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DongzhuoExchange";
         mainViewClass = "DailyQuestioningPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_mcItem[_loc1_][1].gotoAndStop(1);
            _loc1_++;
         }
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
      
      private function OnSubmit(param1:MouseEvent) : void
      {
         if(this.select < 0)
         {
            PromptControl.getInstance().autoDestroyText("请选择选项");
            return;
         }
         DailyQuestioningSend.requestUnifyBeastSetProd(select + 1);
      }
      
      private function OnSelsect(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         select = m_mcList.indexOf(MovieClip(param1.currentTarget));
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(_loc2_ == select)
            {
               m_mcItem[_loc2_][1].gotoAndStop(2);
            }
            else
            {
               m_mcItem[_loc2_][1].gotoAndStop(1);
            }
            _loc2_++;
         }
         this.refreshTime();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         m_id = DailyQuestioningCallback.id;
         if(m_id != 0)
         {
            m_answer = DailyQuestioningCallback.answer;
            m_judge = DailyQuestioningCallback.judge;
         }
         if(!m_mainView || m_id == 0)
         {
            return;
         }
         var _loc1_:Object = DailyQuestioningControl.getInstance().getQuestionDataById(m_id);
         m_txtQuestion.text = _loc1_["Question"];
         m_btnTage.visible = false;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_mcItem[_loc2_][2].text = _loc1_["Choose" + (_loc2_ + 1)];
            m_mcItem[_loc2_][3].visible = false;
            if(m_answer != 0 && m_judge < 3)
            {
               m_mcItem[m_answer - 1][1].gotoAndStop(2);
               m_mcItem[m_answer - 1][3].visible = true;
               if(m_judge == 2)
               {
                  m_mcItem[m_answer - 1][3].gotoAndStop(1);
               }
               else
               {
                  m_mcItem[m_answer - 1][3].gotoAndStop(2);
               }
               if(m_mcList[_loc2_].hasEventListener("click"))
               {
                  m_mcList[_loc2_].removeEventListener("click",OnSelsect);
               }
            }
            else
            {
               m_mcList[_loc2_].addEventListener("click",OnSelsect);
            }
            this.refreshTime();
            _loc2_++;
         }
         this.turnToMix();
      }
      
      public function turnToMix() : void
      {
         if(m_judge == 1)
         {
            this.hide();
         }
      }
      
      public function refreshTime() : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = DailyQuestioningControl.getInstance().statusEndTime - _loc2_;
         if(_loc1_ <= 0)
         {
            this.m_txtDesc.htmlText = "";
            m_btnSubmit.filters = null;
         }
         else
         {
            this.m_txtDesc.htmlText = "等待<font color=\'#ff0000\'>" + _loc1_ + "</font>秒可继续答题";
            m_btnSubmit.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
   }
}

