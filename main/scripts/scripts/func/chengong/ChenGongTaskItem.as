package func.chengong
{
   import control.mouse.MouseControl;
   import data.newTask.NewSubTaskData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import func.mission.DataSubMissionControl;
   import net.protocol.chengong.ChenGongSend;
   
   public class ChenGongTaskItem
   {
      
      private const ITEM_WIDTH:int = 100;
      
      private const ITEM_HEIGHT:int = 150;
      
      private var m_originPosition:Array = [[228,40],[350,40],[474,40],[600,40]];
      
      private var m_endPosition:Array = [[5,31],[105,31],[5,181],[105,181]];
      
      private var m_mcTaskItem:MovieClip;
      
      private var m_iIndex:int;
      
      private var m_task:NewSubTaskData;
      
      private var m_iBtnState:int;
      
      private var m_mcEffect:MovieClip;
      
      private var m_mcEffect1:MovieClip;
      
      public function ChenGongTaskItem(param1:MovieClip, param2:int)
      {
         super();
         m_mcTaskItem = param1;
         m_iIndex = param2;
         initItem();
      }
      
      private function initItem() : void
      {
         m_mcTaskItem.buttonMode = true;
         m_mcTaskItem.addEventListener("mouseOver",onMouseOver);
         m_mcTaskItem.addEventListener("mouseOut",onMouseOut);
         m_mcTaskItem.addEventListener("mouseUp",onMouseUp);
         m_mcTaskItem.addEventListener("mouseDown",onMouseDown);
         m_task = DataSubMissionControl.getInstance().getSubTask(int(ChenGongController.instance.getXMLStr(m_iIndex,"CondId")));
         m_mcEffect = m_mcTaskItem["fla_mcEffect"];
         m_mcEffect.visible = false;
         m_mcEffect1 = m_mcTaskItem["fla_mcEffect1"];
         m_mcEffect1.visible = false;
         updateData();
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         if(m_iBtnState == 2)
         {
            return;
         }
         ChenGongController.instance.nowTask = m_task;
         ChenGongController.instance.onUpdateIndex(1);
         if(!isCanMovie())
         {
            return;
         }
         m_mcTaskItem.stopDrag();
         MouseControl.getInstance().backToNormalDrag();
         surePosition();
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         if(m_iBtnState == 2)
         {
            return;
         }
         if(!isCanMovie())
         {
            return;
         }
         m_mcTaskItem.startDrag(false,new Rectangle(0,0,700,260));
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(m_iBtnState == 2)
         {
            return;
         }
         m_mcEffect.visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(m_iBtnState == 2)
         {
            return;
         }
         m_mcEffect.visible = false;
         onMouseUp(null);
      }
      
      public function updateData() : void
      {
         var _loc1_:Array = ChenGongController.instance.arrTaskData;
         for each(var _loc2_:Array in _loc1_)
         {
            if(_loc2_[0] == m_task.id)
            {
               if(_loc2_[3] == 1)
               {
                  onSetPosition(m_endPosition[m_iIndex - 1][0],m_endPosition[m_iIndex - 1][1]);
                  m_iBtnState = 2;
                  m_mcTaskItem.filters = [];
               }
               else
               {
                  onSetPosition(m_originPosition[m_iIndex - 1][0],m_originPosition[m_iIndex - 1][1]);
                  m_iBtnState = _loc2_[1];
                  if(_loc2_[1] == 1)
                  {
                     m_mcTaskItem.filters = [new GlowFilter(16711680,1,2,2,5,1)];
                  }
                  else
                  {
                     m_mcTaskItem.filters = [];
                  }
               }
            }
         }
         var _loc3_:NewSubTaskData = ChenGongController.instance.nowTask;
         if(_loc3_ == null)
         {
            m_mcEffect1.visible = false;
         }
         else if(m_task.id == _loc3_.id)
         {
            m_mcEffect1.visible = true;
         }
         else
         {
            m_mcEffect1.visible = false;
         }
      }
      
      private function isCanMovie() : Boolean
      {
         if(m_iBtnState == 1)
         {
            return true;
         }
         return false;
      }
      
      private function surePosition() : void
      {
         var _loc1_:int = int(m_endPosition[m_iIndex - 1][0]);
         var _loc2_:int = int(m_endPosition[m_iIndex - 1][1]);
         var _loc3_:int = m_mcTaskItem.x;
         var _loc4_:int = m_mcTaskItem.y;
         if(_loc3_ > _loc1_ - 100 && _loc3_ < _loc1_ + 100 && _loc4_ > _loc2_ - 150 && _loc4_ < _loc2_ + 150)
         {
            onSetPosition(m_endPosition[m_iIndex - 1][0],m_endPosition[m_iIndex - 1][1]);
            ChenGongSend.requestChenGongPuzzle(this.m_task.id);
         }
         else
         {
            onSetPosition(m_originPosition[m_iIndex - 1][0],m_originPosition[m_iIndex - 1][1]);
         }
      }
      
      private function onSetPosition(param1:int, param2:int) : void
      {
         m_mcTaskItem.x = param1;
         m_mcTaskItem.y = param2;
      }
      
      public function onClickAuto() : void
      {
         if(m_mcTaskItem)
         {
            m_mcTaskItem.dispatchEvent(new MouseEvent("mouseUp"));
         }
      }
   }
}

