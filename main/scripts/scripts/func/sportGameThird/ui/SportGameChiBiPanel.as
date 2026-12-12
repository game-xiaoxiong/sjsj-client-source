package func.sportGameThird.ui
{
   import cfg.Global;
   import cookie.CacheData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportChiBiData;
   import ui.commonComponent.CommonWindow;
   import ui.story.NewStoryModule;
   import ui.topButton.TopButtonControl;
   import uiComponent.tip.F_itemTip;
   
   public class SportGameChiBiPanel extends CommonWindow
   {
      
      private var m_itemChiBiVec:Vector.<SportGameItemChiBi>;
      
      private var m_btnHelp:F_itemTip;
      
      private var m_mcFire:MovieClip;
      
      private var m_data:SportChiBiData;
      
      private var m_txtLeftCount:TextField;
      
      private var m_txtDate:TextField;
      
      public function SportGameChiBiPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         super.abs_initChildrenName();
         m_btnHelp = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_btnHelp.tipWidth = 320;
         m_btnHelp.tipContent = "<font color=\'#00FF00\'> 活动规则：</font>\n<font color=\'#FFFF00\'>1</font>武魂达到50级才可征战赤壁，镶嵌和寻宝武魂无法参与\n<font color=\'#FFFF00\'>2</font>每次开始时，玩家可选择8个以内的武魂征战赤壁\n<font color=\'#FFFF00\'>3</font>武魂按初始排序依次出战，战斗中无法切换武魂，无法使用复活币\n<font color=\'#FFFF00\'>4</font>征战过程中，我方武魂的生命值不会重置，已阵亡武魂不能复活\n<font color=\'#FFFF00\'>5</font>每天拥有3次挑战次数，次数每日重置\n<font color=\'#FFFF00\'>6</font>副本进度和奖励每周五重置";
         m_itemChiBiVec = new Vector.<SportGameItemChiBi>();
         _loc5_ = 1;
         while(_loc5_ <= 8)
         {
            m_itemChiBiVec.push(new SportGameItemChiBi(m_mainView["fla_mcPoint" + _loc5_],this,_loc5_));
            _loc5_++;
         }
         m_mcFire = m_mainView["fla_mcFire"];
         pushMovingObject(m_mcFire);
         m_data = SportGameThirdControl.getInstance().dataChiBi;
         m_txtLeftCount = m_mainView["fla_txtLeftCount"];
         m_txtDate = m_mainView["fla_txtDate"];
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("CHIBI");
         var _loc6_:String = _loc1_["Param4"];
         var _loc4_:Array = _loc6_.split(";");
         _loc2_ = [];
         _loc3_ = [];
         _loc2_ = _loc4_[0].split(",");
         _loc3_ = _loc4_[1].split(",");
         m_txtDate.text = _loc2_[0] + "." + _loc2_[1] + "-" + _loc3_[0] + "." + _loc3_[1];
      }
      
      private function onHelpClick(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openPanel(11);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameChiBi";
         mainViewClass = "SportGameChiBi_MainView_Mc";
         exclusiveType = 4;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.updateItemChiBi();
      }
      
      override public function hide() : void
      {
         super.hide();
         SportGameThirdControl.getInstance().HIDE_MSG = false;
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         if(CacheData.getInstance().getCache("SportGame_ChiBi") == 0)
         {
            Global.g_LocalEvents.addEventListener("STORY_OVER",showDialogEnd);
            NewStoryModule.getInstance().startStory(500037);
            CacheData.getInstance().setCache("SportGame_ChiBi",1);
         }
         else
         {
            showDialogEnd();
         }
         this.updateItemChiBi();
      }
      
      protected function showDialogEnd(param1:Event = null) : void
      {
         if(NewStoryModule.getInstance().curStoryId != 500037)
         {
            return;
         }
         switch(m_data.gameStatus)
         {
            case 0:
               if(SportGameThirdControl.getInstance()._leftCount >= 3)
               {
                  return;
               }
               SportGameThirdControl.getInstance().openPanel(10);
               break;
            case 1:
               SportGameThirdControl.getInstance().openPanel(9);
               break;
            case 2:
               SportGameThirdControl.getInstance().openPanel(10);
         }
      }
      
      public function updateItemChiBi() : void
      {
         var _loc1_:int = 0;
         if(m_itemChiBiVec != null)
         {
            _loc1_ = 0;
            while(_loc1_ < m_itemChiBiVec.length)
            {
               m_itemChiBiVec[_loc1_].readyToUpdate();
               m_itemChiBiVec[_loc1_].update();
               _loc1_++;
            }
         }
         m_txtLeftCount.text = 3 - SportGameThirdControl.getInstance()._leftCount + "/3";
      }
   }
}

