package func.chengong
{
   import cookie.CacheData;
   import data.GameData;
   import data.newTask.NewSubTaskData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.mission.MissionModule;
   import net.protocol.chengong.ChenGongSend;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class ChenGongNotSoul
   {
      
      private var m_mcView:MovieClip;
      
      private var m_mcGrid:F_absGrid;
      
      private var m_btnGet:F_button;
      
      private var m_vecMCBtn:Vector.<ChenGongTaskItem>;
      
      private var m_txtTaskInfo:F_label;
      
      private var m_btnGo:F_button;
      
      private var m_mcFinish:MovieClip;
      
      public function ChenGongNotSoul(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:int = 0;
         m_mcGrid = new F_absGrid(0,m_mcView["fla_mcIcon"]);
         _loc2_ = GameData.g_propList.getProp(10083);
         _loc2_.curHeapNum = 1;
         _loc2_.soulBallLv = 1;
         _loc2_.getDefaultSkill();
         m_mcGrid.addOrUpdateIcon(_loc2_);
         m_btnGet = new F_button(m_mcView["fla_btnGet"]);
         m_btnGet.addEventListener("click",onGetSoul);
         m_vecMCBtn = new Vector.<ChenGongTaskItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_vecMCBtn.push(new ChenGongTaskItem(m_mcView["fla_mcButton" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         m_txtTaskInfo = new F_label(m_mcView["fla_txtTaskInfo"]);
         m_txtTaskInfo.text = "";
         m_btnGo = new F_button(m_mcView["fla_btnGoTo"]);
         m_btnGo.addEventListener("click",onGoTo);
         m_mcFinish = m_mcView["fla_mcFinish"];
         m_mcFinish.visible = false;
         updateData();
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_mcView.visible = param1;
         updateData();
      }
      
      private function onGetSoul(param1:MouseEvent) : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
            return;
         }
         ChenGongSend.requestGetChenGong();
      }
      
      public function updateData() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:NewSubTaskData = ChenGongController.instance.nowTask;
         if(_loc3_ == null)
         {
            _loc5_ = int(m_vecMCBtn.length);
            _loc4_ = _loc5_ - 1;
            while(_loc4_ >= 0)
            {
               m_vecMCBtn[_loc4_].onClickAuto();
               _loc4_--;
            }
            return;
         }
         var _loc1_:Array = ChenGongController.instance.arrTaskData;
         for each(var _loc6_:ChenGongTaskItem in m_vecMCBtn)
         {
            _loc6_.updateData();
         }
         for each(var _loc2_:Array in _loc1_)
         {
            if(_loc2_[3] == 1)
            {
               _loc4_++;
            }
            if(_loc3_.id == _loc2_[0])
            {
               if(_loc2_[3] == 1)
               {
                  m_txtTaskInfo.text = "任务已经完成";
                  m_btnGo.visible = false;
               }
               else if(_loc2_[1] == 1)
               {
                  m_txtTaskInfo.text = "记忆碎片已获得，请拼入左侧陈宫体内";
                  m_btnGo.visible = false;
               }
               else
               {
                  m_txtTaskInfo.htmlText = _loc3_.name + "\n" + _loc3_.describe;
                  m_btnGo.visible = true;
               }
            }
         }
         if(_loc4_ == 4)
         {
            m_btnGet.enabled = true;
            m_mcFinish.visible = true;
         }
         else
         {
            m_mcFinish.visible = false;
            m_btnGet.enabled = false;
         }
      }
      
      private function onGoTo(param1:MouseEvent) : void
      {
         var _loc2_:NewSubTaskData = ChenGongController.instance.nowTask;
         if(_loc2_)
         {
            if(MissionModule.getInstance().missionJumpModule(_loc2_))
            {
               ChenGongController.instance.onClosePanel();
            }
         }
      }
      
      private function showStory() : void
      {
         if(CacheData.getInstance().seeChenGongStory == 0)
         {
            CacheData.getInstance().seeChenGongStory = 1;
            NewStoryModule.getInstance().startStory(500041);
         }
      }
   }
}

