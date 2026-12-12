package func.orbment
{
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.SWFUtils;
   
   public class OneSlotItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_mcShining:MovieClip;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_mcNotOpen:MovieClip;
      
      private var m_mcColorLimit:MovieClip;
      
      private var m_textLevel:F_label;
      
      private var m_textStoneName:F_label;
      
      private var m_currentSoulId:int;
      
      private var m_mcOver:MovieClip;
      
      public function OneSlotItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         m_type = param3;
         this.initName();
      }
      
      private function initName() : void
      {
         this.m_content.mouseEnabled = false;
         this.m_content.mouseChildren = false;
         m_mcShining = m_content["fla_mcShining"] as MovieClip;
         m_mcNotOpen = m_content["fla_mcNotOpen"] as MovieClip;
         m_textLevel = new F_label(m_content["fla_textLevel"] as TextField);
         m_textStoneName = new F_label(m_content["fla_textStoneName"] as TextField);
         m_mcShining.stop();
         m_mcColorLimit = m_content["fla_mcColorLimit"] as MovieClip;
         m_mcColorLimit.stop();
         m_mcShining.visible = false;
         this.m_resetBitmap = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcSlotStone"] as MovieClip,this.m_resetBitmap);
         m_mcOver = m_content["fla_mcOver"] as MovieClip;
         m_mcOver.visible = false;
         this.m_content.addEventListener("click",onSlotSelect);
         this.m_content.addEventListener("mouseOver",onMouseOver);
         this.m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      public function setData(param1:int, param2:int, param3:Boolean = true) : void
      {
         var _loc8_:PropBaseData = null;
         var _loc6_:Boolean = false;
         var _loc11_:SoulSlotData = null;
         var _loc5_:Array = null;
         var _loc12_:SoulSlotXmlData = null;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc13_:OneOrbmentSlot = null;
         var _loc10_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(param2);
         if(_loc10_)
         {
            m_resetBitmap.getBitmapDataByStr(OrbmentModule.STONE_NAME[_loc10_.color - 1]);
            m_resetBitmap.visible = true;
            _loc8_ = GameData.g_propList.getProp(param2);
            if(_loc8_)
            {
               this.m_textStoneName.text = _loc8_.name;
            }
            this.m_content.doubleClickEnabled = true;
            this.m_content.addEventListener("doubleClick",onDoubleClick);
         }
         else
         {
            m_resetBitmap.visible = false;
            this.m_textStoneName.text = "";
            this.m_content.doubleClickEnabled = false;
            this.m_content.removeEventListener("doubleClick",onDoubleClick);
         }
         if(param1 == 0)
         {
            m_textLevel.text = "未开封";
            if(this.m_type == 2)
            {
               _loc6_ = false;
               _loc11_ = SoulModel.getInstance().getSoul(OrbmentModule.getInstance().panelData.slotId);
               if(_loc11_)
               {
                  _loc5_ = _loc11_.ball.orbmentSlotList;
                  if(_loc5_)
                  {
                     _loc12_ = GameData.g_soulKeyBox.getValue(_loc11_.ball.itemId);
                     _loc9_ = int(_loc12_.getRealSlotId(this.m_index));
                     _loc7_ = int(_loc12_.getPreSlot(_loc9_));
                     if(_loc7_ == -1 || _loc5_[int(_loc7_ % 10)] && _loc5_[int(_loc7_ % 10)].level != 0)
                     {
                        _loc6_ = true;
                     }
                  }
               }
               if(!_loc6_)
               {
                  this.m_content.filters = ColorTool.FILTER_GREY_COLOR;
               }
               else
               {
                  this.m_content.filters = null;
               }
            }
         }
         else
         {
            if(this.m_type == 2)
            {
               this.m_content.filters = null;
            }
            m_textLevel.text = "Lv" + param1;
         }
         if(this.m_type == 1)
         {
            if(param1 != 0)
            {
               this.m_content.mouseEnabled = true;
               this.m_content.buttonMode = true;
               m_mcNotOpen.visible = false;
            }
            else
            {
               this.m_content.mouseEnabled = true;
               this.m_content.buttonMode = true;
               m_mcNotOpen.visible = true;
            }
         }
         else
         {
            this.m_content.mouseEnabled = true;
            this.m_content.buttonMode = true;
            if(param1 != 0)
            {
               m_mcNotOpen.visible = false;
            }
            else
            {
               m_mcNotOpen.visible = true;
            }
         }
         if(this.m_index == OrbmentModule.getInstance().selectedSlot)
         {
            this.selected = true;
         }
         else
         {
            this.selected = false;
         }
         var _loc4_:SoulSlotData = SoulModel.getInstance().getSoul(OrbmentModule.getInstance().panelData.slotId);
         if(_loc4_.ball.itemId != this.m_currentSoulId)
         {
            this.m_currentSoulId = _loc4_.ball.itemId;
            _loc13_ = OrbmentSoulLineConfig.getInstance().getSlotData(this.m_currentSoulId,this.m_index);
            if(_loc13_)
            {
               if(_loc13_.limit == 0)
               {
                  this.m_mcColorLimit.gotoAndStop(8);
               }
               else
               {
                  this.m_mcColorLimit.gotoAndStop(_loc13_.limit);
               }
            }
            else
            {
               this.m_mcColorLimit.gotoAndStop(8);
            }
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(param1)
         {
            this.m_mcShining.visible = true;
            this.m_mcShining.play();
         }
         else
         {
            this.m_mcShining.visible = false;
            this.m_mcShining.stop();
         }
      }
      
      private function onSlotSelect(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().setSelectedSlot(this.m_index);
      }
      
      private function onDoubleClick(param1:MouseEvent) : void
      {
         if(OrbmentModule.getInstance().selectedSlot == this.m_index)
         {
            OrbmentModule.getInstance().requestSetItem(0);
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_mcOver.visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_mcOver.visible = false;
      }
   }
}

