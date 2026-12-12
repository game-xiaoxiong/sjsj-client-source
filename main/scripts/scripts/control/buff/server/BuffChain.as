package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.BuffControl;
   import control.buff.IBuff;
   import data.BuffData;
   import data.GameData;
   import data.MonsterData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import render.role.Monster;
   import render.role.Player;
   import ui.prompt.PromptControl;
   
   public class BuffChain extends AbsBuff implements IBuff
   {
      
      private var m_chainSprite:Sprite;
      
      private var m_vecChains:Vector.<MovieClip>;
      
      private var m_current:int;
      
      private var m_endX:Number = 123;
      
      private var m_endY:Number = 234;
      
      private var width_mc:int = 52;
      
      private var m_monsterId:int = 12;
      
      public function BuffChain(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         m_monsterId = int(m_data.values[0]);
         m_chainSprite = new Sprite();
         m_vecChains = new Vector.<MovieClip>();
         m_chainSprite.y = -30;
         if(m_displayRole is Monster)
         {
            (m_displayRole as Monster).addChildAt(m_chainSprite,0);
         }
         else if(m_displayRole is Player)
         {
            (m_displayRole as Player).addChildAt(m_chainSprite,0);
         }
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         super.refresh(param1);
         if(m_complete)
         {
            return;
         }
         m_current += param1;
         if(m_current < 400)
         {
         }
         m_current = 0;
         var _loc5_:int = 0;
         var _loc6_:int = int(m_vecChains.length);
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            if(m_vecChains[_loc5_].parent)
            {
               m_vecChains[_loc5_].parent.removeChild(m_vecChains[_loc5_]);
               m_vecChains[_loc5_].stop();
            }
            _loc5_++;
         }
         var _loc8_:MonsterData = GameData.g_monsterList.getMonsterByType(m_monsterId);
         if(_loc8_ == null)
         {
            return;
         }
         m_endX = _loc8_.x;
         m_endY = _loc8_.y - 30;
         var _loc3_:Number = m_endX - m_roleData.x;
         var _loc4_:Number = m_endY - m_roleData.y - 40;
         var _loc7_:int = Math.round(Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_) / width_mc);
         _loc5_ = 0;
         while(_loc5_ < _loc7_)
         {
            if(_loc5_ < m_vecChains.length)
            {
               m_vecChains[_loc5_].x = width_mc * _loc5_;
               m_chainSprite.addChild(m_vecChains[_loc5_]);
               m_vecChains[_loc5_].play();
            }
            else
            {
               _loc2_ = BuffControl.getInstance().getChains();
               if(_loc2_ == null)
               {
                  PromptControl.getInstance().debugText("锁链资源有问题哦");
                  return;
               }
               m_vecChains.push(_loc2_);
               m_vecChains[_loc5_].x = width_mc * _loc5_;
               m_chainSprite.addChild(m_vecChains[_loc5_]);
               m_vecChains[_loc5_].play();
            }
            _loc5_++;
         }
         m_chainSprite.rotation = Math.atan2(_loc4_,_loc3_) * 180 / 3.141592653589793;
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         super.destroy();
         if(m_chainSprite && m_chainSprite.parent)
         {
            m_chainSprite.parent.removeChild(m_chainSprite);
         }
         var _loc2_:int = int(m_vecChains.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            BuffControl.getInstance().setChains(m_vecChains[_loc1_]);
            _loc1_++;
         }
         m_vecChains.length = 0;
         m_vecChains = null;
      }
   }
}

