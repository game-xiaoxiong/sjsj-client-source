package DataStructure
{
   public class TreeNode
   {
      
      private var m_parent:TreeNode;
      
      private var m_nodeContent:Object;
      
      private var m_childrenNodeVec:Vector.<TreeNode>;
      
      private var m_depth:int = 0;
      
      private var m_flag:int = 0;
      
      public function TreeNode(param1:Object)
      {
         super();
         this.m_nodeContent = param1;
         this.m_childrenNodeVec = new Vector.<TreeNode>();
      }
      
      public function get parent() : TreeNode
      {
         return this.m_parent;
      }
      
      public function set parent(param1:TreeNode) : void
      {
         this.m_parent = param1;
      }
      
      public function appendChild(param1:TreeNode) : void
      {
         param1.parent = this;
         this.m_childrenNodeVec.push(param1);
      }
      
      public function haveChild() : Boolean
      {
         if(this.m_childrenNodeVec.length > 0)
         {
            return true;
         }
         return false;
      }
      
      public function getDepth() : int
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         if(this.haveChild())
         {
            _loc1_++;
         }
         var _loc2_:TreeNode = this.nextChild();
         var _loc3_:int = 0;
         while(Boolean(_loc2_))
         {
            if(_loc2_.haveChild())
            {
               _loc4_ = _loc2_.getDepth();
               if(_loc4_ > _loc3_)
               {
                  _loc3_ = _loc4_;
               }
            }
         }
         return int(_loc1_ + _loc3_);
      }
      
      public function nextChild() : TreeNode
      {
         if(this.m_flag >= this.m_childrenNodeVec.length)
         {
            this.m_flag = 0;
            return null;
         }
         return this.m_childrenNodeVec[this.m_flag];
      }
   }
}

