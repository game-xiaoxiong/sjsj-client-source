package newFunc.animalCamp
{
   import control.TimeManage;
   import control.mouse.IMIMovePanel;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class AnimalCampChi implements IMIMovePanel
   {
      
      private var m_content:MovieClip;
      
      private var m_buildingId:int;
      
      private var m_grid:F_absGrid;
      
      private var m_txtLevel:F_label;
      
      private var m_mcTime:MovieClip;
      
      private var m_txtTime:F_label;
      
      private var m_mcFullLevel:MovieClip;
      
      private var m_btnIncubate:SimpleButton;
      
      private var m_btnUpChi:SimpleButton;
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnReward:SimpleButton;
      
      private var m_icon:AbsIconMove;
      
      private var m_prop:PropBaseData;
      
      private var isTiming:Boolean = false;
      
      private var isDrag:Boolean = true;
      
      private var m_time:int;
      
      public var m_isOne:Boolean = false;
      
      private var m_enable:Boolean;
      
      public function AnimalCampChi(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_buildingId = param2;
         init();
      }
      
      private function init() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_gird"]);
         m_txtLevel = new F_label(m_content["fla_txtLevel"]);
         m_txtLevel.bold = true;
         m_grid.addEventListener("mouseDown",onMouseAbandonDown);
         m_mcTime = m_content["fla_mcTime"] as MovieClip;
         m_txtTime = new F_label(m_content["fla_mcTime"]["fla_txtTime"]);
         m_mcFullLevel = m_content["fla_mcFullLevel"] as MovieClip;
         m_btnIncubate = m_content["fla_btnIncubate"] as SimpleButton;
         m_btnIncubate.addEventListener("click",onIncubate);
         m_btnUpChi = m_content["fla_btnUpChi"] as SimpleButton;
         m_btnUpChi.addEventListener("click",onUpchi);
         m_btnClose = m_content["fla_btnClose"] as SimpleButton;
         m_btnClose.addEventListener("click",onClose);
         m_btnReward = m_content["fla_btnReward"] as SimpleButton;
         m_btnReward.addEventListener("click",onReward);
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         AnimalCampSend.requestUnifyBeastRetriveProd(m_buildingId);
      }
      
      private function onMouseAbandonUp(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function onMouseAbandonDown(param1:MouseEvent) : void
      {
         var _loc2_:IMInteractive = null;
         if(!m_prop && isTiming == false && isDrag == true)
         {
            param1.stopPropagation();
            _loc2_ = MouseControl.getInstance().getCurrentDragThing();
            if(_loc2_)
            {
               MouseControl.getInstance().onMouseUp(this);
            }
         }
         else if(isTiming == true)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该池正在孵化中");
         }
         else if(!m_prop && isTiming == false && isDrag == false)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请点击开蛋");
         }
         else if(m_prop && isTiming == false && isDrag == true)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("删除蛋请点击右上角的叉");
         }
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         updateIcon(null);
         AnimalCampControl.setIndex = 0;
         update();
      }
      
      private function onIncubate(param1:MouseEvent) : void
      {
         KingdomModule.getInstance().openEggPanel(m_buildingId,m_prop);
      }
      
      private function onUpchi(param1:MouseEvent) : void
      {
         KingdomModule.getInstance().openChiPanel(m_buildingId);
      }
      
      public function update() : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         m_mcTime.visible = false;
         m_btnClose.visible = false;
         m_btnIncubate.visible = false;
         m_mcFullLevel.visible = false;
         m_btnUpChi.visible = false;
         m_btnReward.visible = false;
         if(m_buildingId == 103)
         {
            AnimalCampControl.checkChi1 = false;
         }
         if(m_buildingId == 104)
         {
            AnimalCampControl.checkChi2 = false;
         }
         var _loc1_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(m_buildingId);
         if(_loc1_)
         {
            _loc3_ = AnimalCampDataControl.getInstance().getChiData(m_buildingId);
            m_txtLevel.text = "lv." + _loc1_.level.toString();
            if(_loc3_ && _loc3_[0] != 0)
            {
               m_prop = null;
               m_grid.addOrUpdateIconByPropId(_loc3_[0]);
               m_time = _loc3_[1];
               _loc2_ = AnimalCampDataControl.getInstance().getTime(m_time);
               if(_loc2_ > 0 && _loc3_[1] > 0)
               {
                  isTiming = true;
                  m_mcTime.visible = true;
                  TimeManage.getInstance().add(1000,updateRefreshTime);
               }
               else
               {
                  isDrag = false;
                  m_btnReward.visible = true;
               }
               AnimalCampControl.setIndex = 0;
            }
            else
            {
               isDrag = true;
               m_time = 0;
               if(_loc1_.level >= 5)
               {
                  m_mcFullLevel.visible = true;
               }
               else
               {
                  m_btnUpChi.visible = true;
               }
               if(!m_prop)
               {
                  if(m_buildingId == 103)
                  {
                     AnimalCampControl.checkChi1 = true;
                  }
                  if(m_buildingId == 104)
                  {
                     AnimalCampControl.checkChi2 = true;
                  }
                  m_grid.addOrUpdateIcon(null);
                  AnimalCampControl.setIndex = 0;
               }
            }
            if(m_prop && isDrag == true && m_time == 0)
            {
               m_btnIncubate.visible = true;
               m_btnClose.visible = true;
               m_mcFullLevel.visible = false;
            }
         }
      }
      
      public function setEgg(param1:PropBaseData) : void
      {
         if(!m_prop)
         {
            updateIcon(param1);
         }
      }
      
      private function updateRefreshTime() : void
      {
         var _loc1_:int = AnimalCampDataControl.getInstance().getTime(m_time);
         if(_loc1_ > 0)
         {
            m_txtTime.htmlText = DateManage.getInstance().getChangeTimeFormat(_loc1_);
         }
         else
         {
            m_mcTime.visible = false;
            isTiming = false;
            update();
            TimeManage.getInstance().remove(updateRefreshTime);
         }
      }
      
      private function updateIcon(param1:PropBaseData) : void
      {
         m_prop = param1;
         m_grid.addOrUpdateIcon(m_prop);
         update();
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc2_:PropBaseData = null;
         var _loc4_:PropBaseData = null;
         var _loc3_:PropBaseData = null;
         if(!m_prop)
         {
            _loc2_ = (param1 as AbsIconMove).absIconData as PropBaseData;
            _loc4_ = new PropBaseData();
            _loc4_ = GameData.g_propList.getProp(_loc2_.id);
            if(_loc2_.quality)
            {
               _loc4_.quality = _loc2_.quality;
            }
            _loc4_.specId = _loc2_.specId;
            if(_loc4_.ItemKind2 == 187)
            {
               _loc3_ = AnimalCampDataControl.getInstance().getBeastData(_loc4_.specId);
               if(_loc3_.curHeapNum == 1)
               {
                  if(AnimalCampControl.setIndex == _loc4_.specId)
                  {
                     PromptControl.getInstance().autoDestroyText("该天命蛋已设置在池中");
                  }
                  else
                  {
                     updateIcon(_loc3_);
                     AnimalCampControl.setIndex = _loc4_.specId;
                  }
               }
               else
               {
                  updateIcon(_loc4_);
               }
            }
            else
            {
               updateIcon(null);
               PromptControl.getInstance().autoDestroyText("选择的不是天命蛋");
            }
         }
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
         trace("doubleAccept");
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
         trace("pickup");
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
         trace("pickupfinish");
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         trace("throwAway");
      }
      
      public function get enabled() : Boolean
      {
         return m_enable;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         m_enable = param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

