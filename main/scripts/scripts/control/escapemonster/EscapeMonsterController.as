package control.escapemonster
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.TweenControl;
   import control.data.DataActionControl;
   import data.GameData;
   import data.IroleData;
   import data.MonsterData;
   import flash.display.Sprite;
   import render.role.EscapeMonster;
   
   public class EscapeMonsterController extends Sprite implements ITween
   {
      
      private static var m_instance:EscapeMonsterController;
      
      public static const BattleId:Array = [209502,208202,208504,208806,210502,212001];
      
      public static const DRAGON_TOWER_ARR:Array = [209502,210502];
      
      private var m_monsterObj:Object;
      
      public function EscapeMonsterController()
      {
         super();
         m_monsterObj = {};
         TweenControl.getInstance().addTween(this);
      }
      
      public static function isDragonTower(param1:int) : Boolean
      {
         for each(var _loc2_:int in DRAGON_TOWER_ARR)
         {
            if(_loc2_ == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function get instance() : EscapeMonsterController
      {
         if(m_instance == null)
         {
            m_instance = new EscapeMonsterController();
         }
         return m_instance;
      }
      
      public function addMonster(param1:IroleData, param2:Number = 1200) : void
      {
         var _loc4_:MonsterData = param1 as MonsterData;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:MonsterData = new MonsterData();
         _loc3_.h = 0;
         _loc3_.panelDir = _loc4_.panelDir;
         _loc3_.name = _loc4_.name;
         _loc3_.actID = 2;
         _loc3_.soulID = _loc4_.soulID;
         _loc3_.id = _loc4_.id;
         _loc3_.classID = _loc4_.classID;
         _loc3_.x = _loc4_.x;
         _loc3_.y = _loc4_.y;
         _loc3_.speedX = _loc4_.speedX;
         _loc3_.social = GameData.me.social;
         _loc3_.HP = 99999;
         _loc3_.maxHP = 99999;
         var _loc5_:EscapeMonster = new EscapeMonster(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         _loc5_.reset(_loc3_);
         _loc5_.excapeX = param2;
         RenderControl.getInstance().addItem(_loc5_);
         staticCFG.pushSpriteList(_loc5_);
         Global.g_SceneManager.addChildToScene(_loc5_,3);
         m_monsterObj[_loc3_.id] = _loc5_;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Number = NaN;
         for each(var _loc3_:EscapeMonster in m_monsterObj)
         {
            _loc3_.data.panelDir = 1;
            _loc2_ = Number(staticCFG.currentMoveXSpeed);
            _loc3_.data.x += 0.5 * param1 * 1000 * 0.001;
            if(_loc3_.data.x > _loc3_.excapeX)
            {
               removeMonster(_loc3_.data.id);
            }
         }
      }
      
      public function destroy() : void
      {
      }
      
      public function removeMonster(param1:int) : void
      {
         if(m_monsterObj.hasOwnProperty(param1))
         {
            staticCFG.popSpriteList(m_monsterObj[param1]);
            RenderControl.getInstance().removeItem(m_monsterObj[param1]);
            m_monsterObj[param1].destroy();
            delete m_monsterObj[param1];
         }
      }
      
      public function clearAll() : void
      {
         for each(var _loc1_:EscapeMonster in m_monsterObj)
         {
            removeMonster(_loc1_.data.id);
         }
      }
   }
}

