package func.dragonGame
{
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class DragonObj
   {
      
      private var m_dragonObj:MovieClip;
      
      private var m_state:int = -1;
      
      private var m_dir:int = 2;
      
      private var m_isBombon:Boolean;
      
      private var m_sprite:Sprite;
      
      public function DragonObj(param1:MovieClip)
      {
         super();
         m_dragonObj = param1;
         m_sprite = new Sprite();
         initDragon();
      }
      
      private function initDragon() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_dragonObj["fla_mcItem" + _loc1_]["fla_mcEat"].gotoAndStop(1);
            m_dragonObj["fla_mcItem" + _loc1_]["fla_mcBome"].gotoAndStop(1);
            m_dragonObj["fla_mcItem" + _loc1_]["fla_mcRun"].gotoAndStop(1);
            m_dragonObj["fla_mcItem" + _loc1_]["fla_mcBome"].addFrameScript(m_dragonObj["fla_mcItem" + _loc1_]["fla_mcBome"].totalFrames - 2,onBomeEnd);
            _loc1_++;
         }
         dragonState(m_state);
         updateObjDir(1);
         showType();
      }
      
      private function initHitArea() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc1_:BitmapData = new BitmapData(m_dragonObj.width,m_dragonObj.height,true,0);
         _loc1_.draw(m_dragonObj);
         m_sprite.graphics.clear();
         m_sprite.graphics.beginFill(0,0);
         _loc2_ = 0;
         while(_loc2_ < _loc1_.width)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.height)
            {
               if(_loc1_.getPixel32(_loc2_,_loc3_))
               {
                  m_sprite.graphics.drawRect(_loc2_,_loc3_,1,1);
               }
               _loc3_++;
            }
            _loc2_++;
         }
         m_sprite.graphics.endFill();
         m_sprite.x = m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcEat"].x;
         m_sprite.y = m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcEat"].y;
         m_dragonObj.addChild(m_sprite);
      }
      
      public function setPosition(param1:Number, param2:Number) : void
      {
         m_dragonObj.x = param1;
         m_dragonObj.y = param2;
      }
      
      public function updateObjDir(param1:int) : void
      {
         if(m_isBombon)
         {
            return;
         }
         if(m_dir == param1)
         {
            return;
         }
         m_dir = param1;
         m_dragonObj.scaleX = param1;
         if(param1 == -1)
         {
            m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcEat"].x = -270;
            m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcBome"].x = -270;
            m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcRun"].x = -270;
            if(m_sprite != null)
            {
               m_sprite.x = -270;
            }
         }
         else
         {
            m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcEat"].x = 0;
            m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcBome"].x = 0;
            m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcRun"].x = 0;
            if(m_sprite != null)
            {
               m_sprite.x = 0;
            }
         }
      }
      
      public function dragonState(param1:int) : void
      {
         if(m_isBombon)
         {
            return;
         }
         if(param1 == m_state)
         {
            return;
         }
         m_state = param1;
         m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcEat"].gotoAndStop(1);
         m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcBome"].gotoAndStop(1);
         m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcRun"].gotoAndStop(1);
         m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcEat"].visible = false;
         m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcBome"].visible = false;
         m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcRun"].visible = false;
         switch(param1 - 1)
         {
            case 0:
               m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcRun"].visible = true;
               break;
            case 1:
               m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcRun"].visible = true;
               m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcRun"].gotoAndPlay(1);
               break;
            case 2:
               m_isBombon = true;
               m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcBome"].visible = true;
               m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]["fla_mcBome"].gotoAndPlay(1);
         }
      }
      
      public function getObjX() : Number
      {
         return m_dragonObj.x;
      }
      
      public function getObjY() : Number
      {
         return m_dragonObj.y;
      }
      
      public function getObjDir() : int
      {
         return m_dir;
      }
      
      public function setObjX(param1:Number) : void
      {
         if(m_isBombon)
         {
            return;
         }
         m_dragonObj.x = param1;
      }
      
      private function onBomeEnd() : void
      {
         m_isBombon = false;
         dragonState(1);
      }
      
      public function getHitArea() : Sprite
      {
         return m_sprite;
      }
      
      public function showType() : void
      {
         var _loc1_:int = 0;
         m_isBombon = false;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_dragonObj["fla_mcItem" + _loc1_]["fla_mcEat"].gotoAndStop(1);
            m_dragonObj["fla_mcItem" + _loc1_]["fla_mcBome"].gotoAndStop(1);
            m_dragonObj["fla_mcItem" + _loc1_]["fla_mcRun"].gotoAndStop(1);
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_dragonObj["fla_mcItem" + _loc1_].visible = false;
            if(m_dragonObj["fla_mcItem" + _loc1_].parent)
            {
               m_dragonObj.removeChild(m_dragonObj["fla_mcItem" + _loc1_]);
            }
            _loc1_++;
         }
         m_dragonObj.addChild(m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted]);
         m_dragonObj["fla_mcItem" + DragonGameItemInfo.m_iSeleted].visible = true;
         dragonState(0);
         dragonState(1);
         updateObjDir(1);
         initHitArea();
      }
   }
}

