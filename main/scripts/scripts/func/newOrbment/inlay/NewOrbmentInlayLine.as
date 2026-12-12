package func.newOrbment.inlay
{
   import cfg.Global;
   import cfg.GlobalResource;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.newOrbment.NewOrbmentControl;
   import func.newOrbment.NewOrbmentPointItem;
   import func.orbment.OneOrbmentStone;
   import func.orbment.OrbmentConfig;
   import func.orbment.OrbmentModule;
   
   public class NewOrbmentInlayLine
   {
      
      private static const SLOT_COUNT:int = 7;
      
      private var m_content:MovieClip;
      
      private var m_lineId:int;
      
      private var m_slotId:int;
      
      private var m_lineColor:MovieClip;
      
      private var m_firstSlot:NewOrbmentInlaySlot;
      
      private var m_slotVec:Vector.<NewOrbmentInlaySlot>;
      
      private var m_pointVec:Vector.<NewOrbmentPointItem>;
      
      private var m_currentSlotData:SoulSlotData;
      
      private var m_mcMask:MovieClip;
      
      private var m_pointTips:MovieClip;
      
      protected var m_backgroundTips:DisplayObject;
      
      private var m_pointTipsVec:Vector.<NewOrbmentPointItem>;
      
      private var m_mouseLineOverOpen:Boolean;
      
      private var m_mouseLineList:Array = [];
      
      public function NewOrbmentInlayLine(param1:MovieClip, param2:int, param3:NewOrbmentInlaySlot)
      {
         super();
         m_lineId = param2;
         m_firstSlot = param3;
         m_content = param1;
         initName();
      }
      
      public function initName() : void
      {
         var _loc2_:int = 0;
         m_slotVec = new Vector.<NewOrbmentInlaySlot>();
         m_pointVec = new Vector.<NewOrbmentPointItem>();
         m_slotVec.push(m_firstSlot);
         _loc2_ = 1;
         while(_loc2_ < 7)
         {
            m_slotVec.push(new NewOrbmentInlaySlot(m_content["fla_mcSlot" + (_loc2_ + 1)] as MovieClip,m_lineId,_loc2_ + 1));
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            m_pointVec.push(new NewOrbmentPointItem(m_content["fla_mcPoint" + (_loc2_ + 1)] as MovieClip));
            m_pointVec[_loc2_].getPointTypeMc().addEventListener("mouseOver",onPointOver);
            m_pointVec[_loc2_].getPointTypeMc().addEventListener("mouseOut",onPointOut);
            _loc2_++;
         }
         m_pointTips = Global.g_ResourcesManager.getResForDisObj("Fla_OrbmentPointList_Mc") as MovieClip;
         m_backgroundTips = GlobalResource.getDisplayObject(GlobalResource.TOOLTIP);
         m_backgroundTips.width = 360;
         m_backgroundTips.height = 78;
         m_backgroundTips.y = 10;
         m_pointTips.addChildAt(m_backgroundTips,0);
         m_content.addChild(m_pointTips);
         var _loc1_:MovieClip = m_pointTips["fla_xdList"];
         m_pointTipsVec = new Vector.<NewOrbmentPointItem>();
         _loc2_ = 0;
         while(_loc2_ < 14)
         {
            m_pointTipsVec.push(new NewOrbmentPointItem(_loc1_["fla_mcPoint" + (_loc2_ + 1)] as MovieClip));
            m_pointTipsVec[_loc2_].setTypeAndCount(1,0);
            _loc2_++;
         }
         m_pointTips.visible = false;
         m_lineColor = m_content["fla_mcLineColor"] as MovieClip;
         m_mcMask = m_content["fla_mcMask"] as MovieClip;
         m_lineColor.gotoAndStop(this.m_lineId);
      }
      
      protected function onPointOver(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(!m_mouseLineOverOpen)
         {
            return;
         }
         trace("鼠标位置     ",param1.localX,param1.localY);
         m_pointTips.y = m_lineColor.y - 90;
         m_pointTips.x = m_lineColor.x;
         trace("鼠标位置  dddd   ",m_pointTips.x,m_pointTips.y);
         _loc2_ = 0;
         while(_loc2_ < 14)
         {
            if(m_mouseLineList[_loc2_])
            {
               m_pointTipsVec[_loc2_].setTypeAndCount(m_mouseLineList[_loc2_][0],m_mouseLineList[_loc2_][1]);
               m_pointTipsVec[_loc2_].visible = true;
            }
            else
            {
               m_pointTipsVec[_loc2_].visible = false;
            }
            _loc2_++;
         }
         m_pointTips.visible = true;
      }
      
      private function onPointOut(param1:MouseEvent) : void
      {
         m_pointTips.visible = false;
      }
      
      public function refresh(param1:int = 0) : void
      {
         var _loc7_:SoulSlotXmlData = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         if(param1 == 18)
         {
            this.refreshLine();
            return;
         }
         var _loc5_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         var _loc2_:int = 0;
         if(_loc5_ != m_currentSlotData)
         {
            m_currentSlotData = _loc5_;
            _loc7_ = GameData.g_soulKeyBox.getValue(_loc5_.ball.itemId);
            if(_loc7_)
            {
               _loc3_ = _loc7_.getOneLine(this.m_lineId);
               _loc2_ = 0;
               if(_loc3_)
               {
                  for each(var _loc6_:int in _loc3_)
                  {
                     this.m_slotVec[_loc2_].setOrbmentSlotId(_loc6_);
                     _loc2_++;
                  }
                  if(_loc2_ < 1)
                  {
                     _loc2_ = 1;
                  }
                  _loc2_;
                  while(_loc2_ < 7)
                  {
                     this.m_slotVec[_loc2_].setOrbmentSlotId(0);
                     _loc2_++;
                  }
               }
               else
               {
                  _loc2_ = 1;
                  while(_loc2_ < 7)
                  {
                     this.m_slotVec[_loc2_].setOrbmentSlotId(0);
                     _loc2_++;
                  }
               }
            }
         }
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            m_slotVec[_loc4_].refresh(m_currentSlotData);
            _loc4_++;
         }
         this.refreshLine();
      }
      
      private function compare(param1:Array, param2:Array) : int
      {
         return param2[1] - param1[1];
      }
      
      public function refreshLine() : void
      {
         var _loc14_:SoulSlotXmlData = null;
         var _loc16_:Array = null;
         var _loc15_:Boolean = false;
         var _loc11_:Object = null;
         var _loc21_:int = 0;
         var _loc2_:OneOrbmentStone = null;
         var _loc1_:OneOrbmentStone = null;
         var _loc17_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:Array = null;
         var _loc12_:Array = null;
         var _loc13_:Array = null;
         var _loc5_:int = 0;
         var _loc20_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         _loc9_ = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc19_:int = 0;
         _loc7_ = 0;
         var _loc22_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         if(!_loc22_.ball.hasCalculateLine)
         {
            OrbmentModule.calculateLine(_loc22_.ball);
         }
         var _loc23_:Array = _loc22_.ball.lineCountArr;
         var _loc10_:int = NewOrbmentControl.getInstance().panelData.tobeChangeSlotId;
         var _loc24_:int = NewOrbmentControl.getInstance().panelData.tobeChangeStoneId;
         if(_loc10_ != 0)
         {
            _loc14_ = GameData.g_soulKeyBox.getValue(_loc22_.ball.itemId);
            _loc16_ = _loc14_.getSlotLine(_loc10_ % 10);
            _loc15_ = false;
            for each(var _loc18_:int in _loc16_)
            {
               if(this.m_lineId == _loc18_)
               {
                  _loc15_ = true;
                  break;
               }
            }
         }
         else
         {
            _loc15_ = true;
         }
         if(_loc15_)
         {
            m_mcMask.visible = false;
         }
         else
         {
            m_mcMask.visible = true;
         }
         if(_loc10_ != 0 && _loc22_ && _loc22_.ball.orbmentSlotList)
         {
            _loc11_ = _loc22_.ball.orbmentSlotList[_loc10_ % 10];
            _loc21_ = int(_loc11_.item);
            if(_loc21_ > 0)
            {
               _loc2_ = OrbmentConfig.getInstance().getStoneById(_loc21_);
            }
            if(_loc24_ > 0)
            {
               _loc1_ = OrbmentConfig.getInstance().getStoneById(_loc24_);
            }
         }
         m_mouseLineOverOpen = false;
         m_mouseLineList = [];
         if(_loc23_)
         {
            trace("星魂链改变 refreshLine ",_loc23_[this.m_lineId]);
            _loc4_ = [];
            _loc12_ = _loc23_[this.m_lineId];
            if(_loc12_)
            {
               _loc13_ = [];
               _loc5_ = 1;
               while(_loc5_ <= 14)
               {
                  _loc20_ = int(_loc12_[_loc5_]);
                  _loc7_ = 0;
                  if(_loc15_)
                  {
                     _loc17_ = 0;
                     _loc8_ = 0;
                     if(_loc2_)
                     {
                        _loc17_ = _loc2_.getAttrByColor(_loc5_);
                     }
                     if(_loc1_)
                     {
                        _loc8_ = _loc1_.getAttrByColor(_loc5_);
                     }
                     else if(_loc24_ == -1)
                     {
                        _loc8_ = 0;
                     }
                     else
                     {
                        _loc8_ = _loc17_;
                     }
                     _loc7_ = _loc8_ - _loc17_;
                  }
                  if(_loc20_ + _loc7_ > 0)
                  {
                     _loc4_.push([_loc5_,_loc20_ + _loc7_,_loc7_]);
                  }
                  else if(_loc7_ != 0)
                  {
                     _loc13_.push([_loc5_,_loc20_ + _loc7_,_loc7_]);
                  }
                  _loc5_++;
               }
               _loc9_ = 0;
               while(_loc9_ < _loc13_.length)
               {
                  _loc4_.push(_loc13_[_loc9_]);
                  _loc9_++;
               }
               m_mouseLineOverOpen = _loc4_.length > 7;
               m_mouseLineList = _loc4_;
            }
            _loc4_.sort(compare);
            trace("为什么=============================",_loc4_);
            _loc9_ = 0;
            while(_loc9_ < 7)
            {
               if(_loc23_[this.m_lineId])
               {
                  _loc3_ = 0;
                  _loc6_ = 0;
                  _loc19_ = 0;
                  _loc7_ = 0;
                  if(_loc4_[_loc9_])
                  {
                     _loc3_ = int(_loc4_[_loc9_][0]);
                     _loc19_ = int(_loc4_[_loc9_][1]);
                     _loc7_ = int(_loc4_[_loc9_][2]);
                     _loc6_ = _loc19_ - _loc7_;
                  }
                  m_pointVec[_loc9_].setTypeAndCount(_loc3_,_loc6_,_loc7_);
                  if(_loc6_ > 0 || _loc7_ != 0)
                  {
                     m_pointVec[_loc9_].visible = true;
                  }
                  else
                  {
                     m_pointVec[_loc9_].visible = false;
                  }
               }
               else
               {
                  m_pointVec[_loc9_].setTypeAndCount(_loc9_ + 1,0);
                  m_pointVec[_loc9_].visible = false;
               }
               _loc9_++;
            }
         }
         else
         {
            _loc9_ = 0;
            while(_loc9_ < 7)
            {
               m_pointVec[_loc9_].setTypeAndCount(_loc9_ + 1,0);
               _loc9_++;
            }
         }
      }
   }
}

