package func.newOrbment.Imprint
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.newOrbment.NewOrbmentControl;
   import func.orbment.OrbmentModule;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class NewOrbmentImprintHint extends F_window
   {
      
      private var m_currentTargetId:int;
      
      private var m_index:int = 0;
      
      private var m_btnImprint:SimpleButton;
      
      private var m_txtNeed:TextField;
      
      private var m_grid:F_absGrid;
      
      private var m_skillVec:Vector.<F_absGrid>;
      
      private var m_skillEffVec:Vector.<MovieClip>;
      
      private var SkillStoneName:String = "";
      
      private var costStoneName:String = "";
      
      private var needStone:int;
      
      private var haveStone:int;
      
      private var m_awakeSkillId:int;
      
      private var m_skillIdArray:Array;
      
      private var firstClick:Boolean = true;
      
      public function NewOrbmentImprintHint()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         moveable = true;
         this.x = 330;
         this.y = 125;
         this.layer = 9;
         m_resourceList = ["OrbmentPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ImprintHint_MC") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
         m_index = 1;
         firstClick = true;
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_txtNeed = m_mainView["fla_txtNeed"];
         m_grid = new F_absGrid(0,m_mainView["fla_gridStone"]);
         m_btnWakeUp = m_mainView["fla_btnImprint"] as SimpleButton;
         m_btnWakeUp.addEventListener("click",onClick);
         m_skillVec = new Vector.<F_absGrid>();
         m_skillEffVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_skillVec.push(new F_absGrid(0,m_mainView["fla_mcItem" + _loc1_]));
            m_skillVec[_loc1_].buttonMode = true;
            m_skillVec[_loc1_].addEventListener("click",onGridClick);
            m_skillEffVec.push(m_mainView["fla_mcEffect" + _loc1_]);
            m_skillEffVec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(haveStone >= needStone)
         {
            _loc3_ = "确认消耗<font color=\'#FF0000\'>" + needStone + "</font>个<font color=\'#FF0000\'>" + costStoneName + "</font>对该武魂进行以下星魂觉醒:【<font color=\'#FF0000\'>" + SkillStoneName + "</font>】吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",2,confirmClickCancel);
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText(costStoneName + "数量不足");
         }
      }
      
      private function confirmClickCancel() : void
      {
         NewOrbmentControl.getInstance().requestAwake(m_skillIdArray[m_index]);
      }
      
      public function setTargetId(param1:int) : void
      {
         this.m_currentTargetId = param1;
         this.refresh();
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         firstClick = false;
         var _loc2_:int = m_skillVec.indexOf(F_absGrid(param1.currentTarget));
         m_index = _loc2_;
         this.refresh();
      }
      
      public function refresh() : void
      {
         var _loc3_:Array = null;
         _loc3_ = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:SkillData = null;
         var _loc6_:PropBaseData = null;
         _loc6_ = null;
         if(!isPopUp || !m_loadCompleted)
         {
            return;
         }
         if(m_currentTargetId == 25300205 || m_currentTargetId == 25600204)
         {
            _loc3_ = NewOrbmentControl.getInstance().getImprintSkillId(m_currentTargetId + 1);
         }
         else
         {
            _loc3_ = NewOrbmentControl.getInstance().getImprintSkillId(m_currentTargetId);
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            if(_loc3_[_loc5_] == m_currentTargetId && firstClick)
            {
               m_index = _loc5_;
            }
            _loc5_++;
         }
         m_skillIdArray = _loc3_;
         SkillStoneName = "";
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_skillEffVec[_loc4_].gotoAndStop(1);
            _loc2_ = GameData.g_skillAll.getSkill(_loc3_[_loc4_]);
            if(_loc2_)
            {
               _loc2_.quality = 4;
               m_skillVec[_loc4_].addOrUpdateIcon(_loc2_);
               if(_loc4_ == 2)
               {
                  SkillStoneName += _loc2_.name;
               }
               else
               {
                  SkillStoneName += _loc2_.name + "、";
               }
            }
            _loc4_++;
         }
         m_skillEffVec[m_index].gotoAndStop(2);
         if(m_currentTargetId == 25300205 || m_currentTargetId == 25600204)
         {
            _loc6_ = NewOrbmentControl.getInstance().getImprintCost(m_currentTargetId + 1,m_index);
         }
         else
         {
            _loc6_ = NewOrbmentControl.getInstance().getImprintCost(m_currentTargetId,m_index);
         }
         var _loc1_:PropBaseData = GameData.g_propList.getProp(int(_loc6_.avatarResId));
         _loc1_.curHeapNum = OrbmentModule.getInstance().getItemNum(int(_loc6_.avatarResId));
         m_grid.addOrUpdateIconByPropId(int(_loc6_.avatarResId));
         costStoneName = _loc6_.name;
         needStone = int(_loc6_.curHeapNum);
         haveStone = _loc1_.curHeapNum;
         if(haveStone >= needStone)
         {
            m_txtNeed.htmlText = "<font color=\'#33CC00\'>" + haveStone + "</font>/" + needStone;
         }
         else
         {
            m_txtNeed.htmlText = "<font color=\'#FF0000\'>" + haveStone + "</font>/" + needStone;
         }
         m_awakeSkillId = NewOrbmentControl.getInstance().getAwakeSkillIdById(m_currentTargetId - 1);
      }
   }
}

