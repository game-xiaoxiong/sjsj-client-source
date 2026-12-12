package control.pass.passType
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.DelayManage;
   import control.RenderControl;
   import control.data.DataActionControl;
   import control.player.RoleMonsterControl;
   import control.sceneAnimation.SceneAnimationControl;
   import data.passData.PassData;
   import data.passData.specialEvent.IPassSpecialEventData;
   import data.passData.specialEvent.SpecialEventMonsterReach;
   import flash.geom.Point;
   import render.map.Transport;
   import render.role.Monster;
   import ui.prompt.PromptControl;
   
   public class PassTypePreventMonster extends AbsPassType
   {
      
      private var m_monsterShow:SpecialShowMonsterReach = new SpecialShowMonsterReach();
      
      private var m_reachedCount:int = 0;
      
      private var m_totalCount:int;
      
      private var m_strDes:String;
      
      private var m_transportVec:Vector.<Transport>;
      
      public function PassTypePreventMonster(param1:PassData)
      {
         super(param1);
      }
      
      private function initTransport() : void
      {
         var _loc1_:SpecialEventMonsterReach = null;
         var _loc3_:Vector.<Point> = undefined;
         var _loc4_:Transport = null;
         if(this.m_cachePassData && this.m_cachePassData.specialEventArr && this.m_cachePassData.specialEventArr[2])
         {
            _loc1_ = this.m_cachePassData.specialEventArr[2] as SpecialEventMonsterReach;
            if(_loc1_)
            {
               _loc3_ = _loc1_.PointVec;
               m_transportVec = new Vector.<Transport>();
               for each(var _loc2_:Point in _loc3_)
               {
                  _loc4_ = new Transport(-1,"城门入口",Global.g_ResourcesManager,DataActionControl.getInstance());
                  Global.g_SceneManager.addChildToScene(_loc4_.self,3);
                  staticCFG.pushSpriteList(_loc4_);
                  RenderControl.getInstance().addItem(_loc4_);
                  _loc4_.x = _loc2_.x;
                  _loc4_.y = _loc2_.y;
                  m_transportVec.push(_loc4_);
               }
            }
         }
      }
      
      override public function initType() : void
      {
         var _loc1_:IPassSpecialEventData = null;
         m_reachedCount = 0;
         this.addSpecialEventListener(6,onMonsterReach);
         if(this.m_cachePassData && this.m_cachePassData.specialEventArr)
         {
            _loc1_ = this.m_cachePassData.specialEventArr[2];
            if(_loc1_ && _loc1_ is SpecialEventMonsterReach)
            {
               m_totalCount = (_loc1_ as SpecialEventMonsterReach).monsterCount;
               m_strDes = (_loc1_ as SpecialEventMonsterReach).strDes;
            }
            m_monsterShow.show();
            m_monsterShow.setMonsterCount(m_reachedCount,m_totalCount,m_strDes);
         }
         this.initTransport();
      }
      
      private function onMonsterReach(param1:Array) : void
      {
         var _loc4_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc2_:int = int(param1[2]);
         m_reachedCount = m_reachedCount + 1;
         for each(var _loc5_:Transport in this.m_transportVec)
         {
            _loc5_.changeRed();
         }
         var _loc6_:Monster = RoleMonsterControl.getInstance().getMonster(_loc3_) as Monster;
         if(_loc6_)
         {
            _loc6_.visible = false;
         }
         if(_loc2_ != 2)
         {
            if(_loc2_ == 1)
            {
               PromptControl.getInstance().autoDestroyText("怪物到达指定地点数量足够，你赢了");
            }
            else if(_loc2_ == 0)
            {
               PromptControl.getInstance().autoDestroyText("守卫不力，小武将请重新来过。");
               DelayManage.getInstance().doDelay(1000,SceneAnimationControl.getInstance().addFailSlowDown);
               this.delayLeavePass();
            }
         }
         m_monsterShow.setMonsterCount(m_reachedCount,m_totalCount,m_strDes);
      }
      
      override public function destroy() : void
      {
         var _loc1_:Transport = null;
         super.destroy();
         if(m_monsterShow)
         {
            this.m_monsterShow.hide();
            this.m_monsterShow = null;
         }
         if(m_transportVec)
         {
            while(m_transportVec.length > 0)
            {
               _loc1_ = m_transportVec.pop();
               RenderControl.getInstance().removeItem(_loc1_);
               Global.g_SceneManager.removeChildFromScene(_loc1_.self,3);
               staticCFG.popSpriteList(_loc1_);
               _loc1_.destroy();
            }
            m_transportVec = null;
         }
      }
   }
}

